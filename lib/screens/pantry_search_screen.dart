import "dart:async";

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:tutorial_coach_mark/tutorial_coach_mark.dart";

import "../analytics/analytics_api.dart";
import "../analytics/analytics_service.dart";
import "../api/api_client.dart";
import "../auth/auth_controller.dart";
import "../localization/app_localizations.dart";
import "../theme/app_tokens.dart";
import "../theme/token_input.dart";
import "../utils/ui_utils.dart";
import "../widgets/common/recipe_grid_tile.dart";
import "../widgets/common/skeletons.dart";
import "../widgets/common/token_widgets.dart";
import "../recipes/recipe_detail_screen.dart";
import "../search/pantry_entry.dart";
import "../search/search_api.dart";
import "../search/search_models.dart";
import "../services/app_tour_service.dart";
import "../shopping/shopping_list_controller.dart";
import "../utils/error_utils.dart";
import "../widgets/empty_state_widget.dart";
import "../widgets/search/search_notice.dart";
import "welcome_screen.dart";

/// "Cook with what you have": the ingredients side of the Search tab. The tab
/// keeps it alive behind the name side, so the ingredients stay.
class PantrySearchScreen extends StatefulWidget {
  const PantrySearchScreen({
    super.key,
    required this.apiClient,
    required this.shoppingListController,
    required this.onSearchDish,
    this.auth,
  });

  final ApiClient apiClient;
  final ShoppingListController shoppingListController;
  final AuthController? auth;

  /// The user typed a dish as an ingredient and wants its recipe.
  final ValueChanged<String> onSearchDish;

  @override
  State<PantrySearchScreen> createState() => PantrySearchScreenState();
}

/// Public so the Search tab can bring ingredients here and run the tour.
class PantrySearchScreenState extends State<PantrySearchScreen> {
  late final SearchApi searchApi;
  final TextEditingController _ingredientController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  final List<String> _selectedIngredients = [];
  List<SearchResult> _results = [];
  String? _nextCursor;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _chipsExpanded = false;

  /// The input panel is open. A search folds it into a list of the
  /// ingredients, with the recipes below.
  bool _editing = true;
  String? _error;
  int _matchThreshold = 70;

  // What the current results were searched with. Chips and the slider stay
  // editable, so paging must reuse these, not the live values.
  List<String> _searchedIngredients = const [];
  int _searchedThreshold = 70;

  // Bumped on every new search; responses for an older one are dropped.
  int _gen = 0;

  /// Nothing reached the threshold; showing the closest recipes below it.
  bool _relaxed = false;

  /// The results are the tour's, for someone who hasn't seen the threshold yet.
  bool _inTour = false;
  List<SearchCorrection> _corrections = const [];
  List<UnmatchedEntry> _unmatched = const [];

  /// The backend split an entry into several ("ჭარხალი ხახვი კარტოფილი").
  bool _separated = false;

  /// Entries that were split, as typed: shows how people write these.
  final List<String> _typed = [];

  final GlobalKey _inputKey = GlobalKey();
  final GlobalKey _haveKey = GlobalKey();
  final GlobalKey _firstMatchKey = GlobalKey();
  TutorialCoachMark? _tip;

  @override
  void initState() {
    super.initState();
    searchApi = SearchApi(widget.apiClient);
    _scrollController.addListener(_onScroll);
  }

  /// This side of the Search tab is what the user sees now.
  bool get _onScreen => ModalRoute.of(context)?.isCurrent == true && Visibility.of(context);

  /// Adds [ingredients] to the ones picked here, ready to search.
  void add(List<String> ingredients) {
    setState(() {
      for (final ingredient in ingredients) {
        _select(ingredient);
      }
      _editing = true;
    });
  }

  /// Searches for exactly [ingredients].
  Future<void> searchFor(List<String> ingredients, {bool fromSearchBox = false, bool inTour = false}) {
    _ingredientController.clear();
    _selectedIngredients.clear();
    ingredients.forEach(_select);
    return _search(fromSearchBox: fromSearchBox, inTour: inTour);
  }

  void _select(String ingredient) {
    final name = ingredient.toLowerCase();
    if (!_selectedIngredients.contains(name)) _selectedIngredients.add(name);
  }

  /// Once per device, how to type the ingredients.
  Future<void> showFirstTip() async {
    if (await AppTourService.hasSeenPantryTip()) return;
    // After the panel has been seen.
    await Future.delayed(const Duration(milliseconds: 450));
    if (!mounted || !_onScreen || !_editing || _tip != null) return;
    _showTip(inTour: false);
  }

  /// The tour's step here: recipes for [ingredients], then a tip on reading
  /// the first one. Completes with whether to go on with the tour.
  Future<bool> runTour(List<String> ingredients) async {
    await searchFor(ingredients, inTour: true);
    // The recipes are what's seen first.
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted || !_onScreen) return false;
    return _showTip(inTour: true);
  }

  Future<bool> _showTip({required bool inTour}) {
    final localizations = AppLocalizations.of(context);
    _focusNode.unfocus();
    AppTourService.markPantryTipSeen();
    if (inTour) AnalyticsService().logOnboardingStepView(2);
    final goOn = Completer<bool>();
    void closed(bool result) {
      _tip = null;
      if (!goOn.isCompleted) goOn.complete(result);
    }

    // Null without results (offline, say) or once scrolled away: then the tip
    // is about adding ingredients.
    final match = inTour && _firstMatchKey.currentContext != null ? _results.firstOrNull?.ingredientMatch : null;
    final GlobalKey target;
    final String title;
    final String description;
    if (match != null) {
      target = _firstMatchKey;
      title = localizations?.tourMatchTitle(match.percentage, match.matchedCount, match.totalCount) ??
          "${match.percentage}%: you have ${match.matchedCount} of ${match.totalCount} ingredients";
      description = [
        if (match.missing.isNotEmpty) localizations?.tourMatchMissing ?? "What's missing is in red.",
        localizations?.tourMatchMore ?? "Tap “Change” and add what else you have for better matches.",
      ].join(" ");
    } else {
      target = _editing ? _inputKey : _haveKey;
      title = inTour
          ? (localizations?.tourAnythingElse ?? "Have anything else?")
          : (localizations?.pantryTipTitle ?? "Type what you have");
      description = _editing
          ? (localizations?.pantryTipDescription ??
              "Type an ingredient and tap +. Adding several? Separate them with commas: onion, tomato")
          : (localizations?.tourAddMore ??
              "Tap “Change” and add it. Adding several? Separate them with commas: onion, tomato");
    }

    _tip = AppTourService.showTip(
      context,
      target: target,
      title: title,
      description: description,
      onDone: () => closed(true),
      onSkip: inTour ? () => closed(false) : null,
    );
    return goOn.future;
  }

  /// Back closes the tip first. Returns whether there was one.
  bool closeTip() {
    final tip = _tip;
    tip?.finish();
    return tip != null;
  }

  void scrollToTop() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _ingredientController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels > _scrollController.position.maxScrollExtent - 300 &&
        !_isLoading &&
        !_isLoadingMore &&
        _nextCursor != null) {
      _loadMore();
    }
  }

  /// Adds one chip per ingredient ("ქათამი, ხახვი და ნიორი" → 3 chips).
  void _addIngredient(String input) {
    final entries = splitPantryEntry(input);
    if (entries.length > 1) _typed.add(input.trim());
    setState(() {
      entries.forEach(_select);
      _ingredientController.clear();
    });
  }

  void _removeIngredient(String ingredient) {
    setState(() {
      _selectedIngredients.remove(ingredient);
    });
  }

  void _toggleIngredient(String ingredient) {
    if (_selectedIngredients.contains(ingredient)) {
      _removeIngredient(ingredient);
    } else {
      setState(() => _selectedIngredients.add(ingredient));
    }
  }

  Future<void> _search({bool fromSearchBox = false, bool inTour = false}) async {
    // Text still in the box counts too: no need to press + first.
    _addIngredient(_ingredientController.text);
    if (_selectedIngredients.isEmpty) {
      ErrorUtils.showError(context, AppLocalizations.of(context)?.addAtLeastOneIngredient ?? "Please add at least one ingredient");
      return;
    }

    _focusNode.unfocus(); // let the results show instead of the keyboard
    final gen = ++_gen;
    final ingredients = List<String>.unmodifiable(_selectedIngredients);
    final threshold = _matchThreshold;

    setState(() {
      _isLoading = true;
      _isLoadingMore = false;
      _error = null;
      _results = [];
      _nextCursor = null;
      _relaxed = false;
      _inTour = inTour;
      _corrections = const [];
      _unmatched = const [];
      _separated = false;
      _editing = false;
      _chipsExpanded = false;
      _searchedIngredients = ingredients;
      _searchedThreshold = threshold;
    });

    try {
      final response = await searchApi.searchByIngredients(
        haveIngredients: ingredients,
        matchThreshold: threshold,
        relaxed: true,
      );

      if (!mounted || gen != _gen) return;

      final separated = response.entries.isNotEmpty && !listEquals(response.entries, ingredients);
      if (separated) _typed.addAll(ingredients.where((e) => !response.entries.contains(e)));

      setState(() {
        _results = response.items;
        _nextCursor = response.nextCursor;
        _relaxed = response.relaxed;
        _corrections = response.corrections;
        _unmatched = response.unmatched;
        _separated = separated;
        _isLoading = false;
        if (separated) {
          _searchedIngredients = response.entries;
          // Show one chip per ingredient, unless the chips were edited meanwhile.
          if (listEquals(_selectedIngredients, ingredients)) {
            _selectedIngredients
              ..clear()
              ..addAll(response.entries);
          }
        }
      });

      // Pantry searches weren't tracked before; this is the data for tuning.
      AnalyticsApi(widget.apiClient).trackSearch(
        query: _searchedIngredients.join(", "),
        filters: {
          "mode": "pantry",
          "threshold": threshold,
          "relaxed": response.relaxed,
          "results": response.items.length,
          if (fromSearchBox) "from": "search_box",
          if (_typed.isNotEmpty) "typed": _typed.join(" / "),
        },
      );
      _typed.clear();
    } catch (e) {
      if (!mounted || gen != _gen) return;
      setState(() {
        _error = ErrorUtils.getUserFriendlyMessage(e, context);
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_isLoading || _isLoadingMore || _nextCursor == null) return;
    final gen = _gen;

    setState(() => _isLoadingMore = true);

    try {
      final response = await searchApi.searchByIngredients(
        haveIngredients: _searchedIngredients,
        matchThreshold: _searchedThreshold,
        relaxed: true,
        cursor: _nextCursor,
      );

      if (!mounted || gen != _gen) return;

      setState(() {
        _results.addAll(response.items);
        _nextCursor = response.nextCursor;
        _isLoadingMore = false;
      });
    } catch (e) {
      if (!mounted || gen != _gen) return;
      setState(() => _isLoadingMore = false);
    }
  }

  void _openRecipeDetail(SearchResult recipe) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RecipeDetailScreen(
          recipeId: recipe.id,
          seed: RecipeSeed.fromSearchResult(recipe),
          apiClient: widget.apiClient,
          auth: widget.auth,
          shoppingListController: widget.shoppingListController,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_editing) {
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: _InputPanel(
          inputKey: _inputKey,
          controller: _ingredientController,
          focusNode: _focusNode,
          selected: _selectedIngredients,
          onAdd: _addIngredient,
          onRemove: _removeIngredient,
          onToggle: _toggleIngredient,
          matchThreshold: _matchThreshold,
          onThresholdChanged: (value) => setState(() => _matchThreshold = value),
          onSearch: _search,
        ),
      );
    }

    final header = [
      _HavePanel(
        key: _haveKey,
        ingredients: _selectedIngredients,
        expanded: _chipsExpanded,
        onToggleExpanded: () => setState(() => _chipsExpanded = !_chipsExpanded),
        onChange: () => setState(() => _editing = true),
      ),
      const SizedBox(height: 12),
      ..._buildStatus(),
    ];

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: header.length + _results.length + (_isLoadingMore ? 1 : 0),
      itemBuilder: (context, i) {
        if (i < header.length) return header[i];
        final index = i - header.length;
        if (index == _results.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final recipe = _results[index];
        return _RecipeMatchCard(
          cardKey: index == 0 ? _firstMatchKey : null,
          recipe: recipe,
          onTap: () => _openRecipeDetail(recipe),
        );
      },
    );
  }

  /// Between the ingredients and the recipes: loading, an error, or how the
  /// search was understood.
  List<Widget> _buildStatus() {
    final localizations = AppLocalizations.of(context);

    if (_isLoading) return const [RecipeRowSkeleton(gap: 12, padding: EdgeInsets.zero)];

    if (_error != null) {
      return [
        Padding(
          padding: const EdgeInsets.only(top: 48),
          child: ErrorStateWidget(message: _error!, onRetry: _search),
        ),
      ];
    }

    final notices = <String>[
      if (_separated)
        localizations?.pantrySeparated ?? "We searched for each ingredient separately",
      for (final c in _corrections)
        localizations?.pantryCorrection(c.from, c.to) ?? "Searched for “${c.to}” instead of “${c.from}”",
      if (_relaxed && _results.isNotEmpty)
        _inTour
            ? (localizations?.tourClosest ?? "These are the closest to what you have")
            : (localizations?.pantryRelaxedNotice(_searchedThreshold) ??
                "No recipe reaches $_searchedThreshold% — showing the closest matches"),
    ];

    return [
      for (final u in _unmatched) _UnmatchedEntryCard(entry: u, onSearchDish: widget.onSearchDish),
      for (final text in notices) SearchNotice(text, padding: const EdgeInsets.only(bottom: 4)),
      if (notices.isNotEmpty) const SizedBox(height: 8),
      if (_results.isEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 48),
          child: EmptyStateWidget(
            icon: Icons.search_off,
            title: localizations?.noRecipesFound ?? "No recipes found",
            actionLabel: localizations?.pantryChange ?? "Change",
            actionIcon: Icons.edit_outlined,
            onAction: () => setState(() => _editing = true),
          ),
        ),
    ];
  }
}

/// An entry no recipe uses as an ingredient. When it is the name of a dish,
/// the card leads to its recipe.
class _UnmatchedEntryCard extends StatelessWidget {
  const _UnmatchedEntryCard({required this.entry, required this.onSearchDish});

  final UnmatchedEntry entry;
  final ValueChanged<String> onSearchDish;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final localizations = AppLocalizations.of(context);
    final name = entry.entry;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: t.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: t.line)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: entry.hasRecipes ? () => onSearchDish(name) : null,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  entry.hasRecipes
                      ? (localizations?.pantryUnmatchedDish(name) ??
                          "No recipe uses “$name” as an ingredient, but we have a recipe with that name.")
                      : (localizations?.pantryUnmatched(name) ?? "No recipe uses “$name” as an ingredient."),
                  style: TextStyle(fontSize: 14, height: 1.4, color: t.ink),
                ),
                if (entry.hasRecipes) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        localizations?.pantrySeeRecipe ?? "See recipe",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: t.brandInk),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.arrow_forward_rounded, size: 18, color: t.brandInk),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// What the user has: a field, common ingredients to tap, how much of a recipe
/// they must have, and the search button. Green, so that it doesn't look like
/// the name side's search box.
class _InputPanel extends StatelessWidget {
  const _InputPanel({
    required this.inputKey,
    required this.controller,
    required this.focusNode,
    required this.selected,
    required this.onAdd,
    required this.onRemove,
    required this.onToggle,
    required this.matchThreshold,
    required this.onThresholdChanged,
    required this.onSearch,
  });

  /// The field, for the tip to point at.
  final GlobalKey inputKey;
  final TextEditingController controller;
  final FocusNode focusNode;
  final List<String> selected;
  final ValueChanged<String> onAdd;
  final ValueChanged<String> onRemove;
  final ValueChanged<String> onToggle;
  final int matchThreshold;
  final ValueChanged<int> onThresholdChanged;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final localizations = AppLocalizations.of(context);
    final picks = localizations?.pantryQuickPicks ?? const <String>[];
    final typed = selected.where((s) => !picks.contains(s));

    void add() {
      onAdd(controller.text);
      focusNode.requestFocus();
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: t.soft, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            localizations?.pantryGuideTitle ?? "What do you have at home?",
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: t.ink),
          ),
          const SizedBox(height: 12),
          TextField(
            key: inputKey,
            controller: controller,
            focusNode: focusNode,
            style: tokenFieldStyle(t),
            decoration: tokenInputDecoration(
              t,
              hint: localizations?.enterIngredient ?? "e.g. onion, tomato",
              radius: 14,
              onPage: true,
            ).copyWith(
              suffixIcon: Padding(
                padding: const EdgeInsets.all(6),
                child: IconButton.filled(
                  tooltip: localizations?.add ?? "Add",
                  onPressed: add,
                  padding: EdgeInsets.zero,
                  style: IconButton.styleFrom(
                    minimumSize: const Size.square(36),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    backgroundColor: t.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.add_rounded, size: 20),
                ),
              ),
            ),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => add(),
          ),
          const SizedBox(height: 8),
          if (typed.isNotEmpty)
            Wrap(
              spacing: 8,
              children: [
                for (final ingredient in typed)
                  TokenChip(
                    label: ingredient,
                    selected: true,
                    onSoft: true,
                    onDeleted: () => onRemove(ingredient),
                  ),
              ],
            ),
          IngredientPicks(selected: selected, onToggle: onToggle, onSoft: true),
          const SizedBox(height: 12),
          Text.rich(
            TextSpan(
              text: "${localizations?.matchThreshold ?? "Match threshold:"} ",
              children: [
                TextSpan(
                  text: "$matchThreshold%",
                  style: TextStyle(fontWeight: FontWeight.w700, color: t.brandInk),
                ),
              ],
            ),
            style: TextStyle(fontSize: 14, color: t.ink),
          ),
          Slider(
            value: matchThreshold.toDouble(),
            min: 50,
            max: 100,
            divisions: 10,
            label: "$matchThreshold%",
            inactiveColor: t.brand.withValues(alpha: 0.3),
            onChanged: (value) => onThresholdChanged(value.toInt()),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 48,
            child: ValueListenableBuilder(
              valueListenable: controller,
              builder: (context, value, _) => FilledButton(
                onPressed: selected.isEmpty && value.text.trim().isEmpty ? null : onSearch,
                child: Text(
                  localizations?.tourShowRecipes ?? "Show recipes",
                  style: const TextStyle(fontSize: 15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The input panel folded after a search: the ingredients, and a way back to
/// changing them.
class _HavePanel extends StatelessWidget {
  const _HavePanel({
    super.key,
    required this.ingredients,
    required this.expanded,
    required this.onToggleExpanded,
    required this.onChange,
  });

  final List<String> ingredients;
  final bool expanded;
  final VoidCallback onToggleExpanded;
  final VoidCallback onChange;

  static const int _collapsedMax = 4;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final localizations = AppLocalizations.of(context);
    final hidden = ingredients.length - _collapsedMax;

    Widget chip(String label, {bool muted = false}) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: t.card, borderRadius: BorderRadius.circular(16)),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: muted ? FontWeight.w500 : FontWeight.w700,
              color: muted ? t.ink2 : t.brandInk,
            ),
          ),
        );

    return Material(
      color: t.soft,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onChange,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      localizations?.pantryYouHave ?? "You have",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: t.ink),
                    ),
                  ),
                  Icon(Icons.edit_outlined, size: 16, color: t.brandInk),
                  const SizedBox(width: 4),
                  Text(
                    localizations?.pantryChange ?? "Change",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: t.brandInk),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final ingredient in expanded ? ingredients : ingredients.take(_collapsedMax)) chip(ingredient),
                  if (hidden > 0)
                    GestureDetector(
                      onTap: onToggleExpanded,
                      child: chip(
                        expanded
                            ? (localizations?.showLess ?? "less")
                            : (localizations?.nMore(hidden) ?? "+$hidden more"),
                        muted: true,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecipeMatchCard extends StatelessWidget {
  const _RecipeMatchCard({
    required this.cardKey,
    required this.recipe,
    required this.onTap,
  });

  /// On the card itself, without the gap below it: the tour points at it.
  final Key? cardKey;
  final SearchResult recipe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final match = recipe.ingredientMatch;
    final localizations = AppLocalizations.of(context);

    final t = AppTokens.of(context);
    final author = recipe.authorDisplayName?.trim().isNotEmpty == true
        ? recipe.authorDisplayName!.trim()
        : recipe.authorUsername;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
      key: cardKey,
      color: t.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: t.line)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Photo, title and author, match percentage
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RecipeThumb(imageUrl: recipe.imageUrl),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipe.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: t.ink),
                        ),
                        const SizedBox(height: 4),
                        Text(author, style: TextStyle(fontSize: 13, color: t.ink2)),
                      ],
                    ),
                  ),
                  if (match != null) ...[
                    const SizedBox(width: 8),
                    _MatchBadge(percentage: match.percentage),
                  ],
                ],
              ),

              // Ingredient match info
              if (match != null) ...[
                const SizedBox(height: 12),

                // Progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: match.percentage / 100,
                    minHeight: 6,
                    color: t.brand,
                    backgroundColor: t.field,
                  ),
                ),
                const SizedBox(height: 8),

                // Match count
                Text(
                  "${match.matchedCount}/${match.totalCount} ${localizations?.ingredients ?? "ingredients"}",
                  style: Theme.of(context).textTheme.bodySmall,
                ),

                // Missing ingredients
                if (match.missing.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 16,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          "${localizations?.missing ?? "Missing"}: ${match.missing.join(", ")}",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.error,
                              ),
                        ),
                      ),
                    ],
                  ),
                ],

                // Staples the percentage assumes you have (salt, water, oil…)
                if (match.staples.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.kitchen_outlined,
                        size: 16,
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          localizations?.pantryStaples(match.staples.join(", ")) ??
                              "You probably have: ${match.staples.join(", ")}",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                              ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],

              // Cooking time and difficulty
              if (recipe.cookingTimeMin != null || recipe.difficulty != null) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (recipe.cookingTimeMin != null || recipe.cookingTimeMax != null) ...[
                      Icon(
                        Icons.timer_outlined,
                        size: 14,
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        formatCookingTime(localizations, recipe.cookingTimeMin, recipe.cookingTimeMax)!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                      ),
                    ],
                    if ((recipe.cookingTimeMin != null || recipe.cookingTimeMax != null) && recipe.difficulty != null)
                      const SizedBox(width: 16),
                    if (recipe.difficulty != null)
                      Text(
                        _localizedDifficulty(recipe.difficulty!, localizations),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
      ),
    );
  }

  String _localizedDifficulty(String difficulty, AppLocalizations? l10n) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return l10n?.easy ?? difficulty;
      case 'medium':
        return l10n?.medium ?? difficulty;
      case 'hard':
        return l10n?.hard ?? difficulty;
      default:
        return difficulty;
    }
  }
}

class _MatchBadge extends StatelessWidget {
  const _MatchBadge({required this.percentage});

  final int percentage;

  /// 80%+ in the brand greens, lower in neutral `field`/`ink2`.
  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final good = percentage >= 80;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: good ? t.soft : t.field,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        "$percentage%",
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: good ? t.brandInk : t.ink2),
      ),
    );
  }
}
