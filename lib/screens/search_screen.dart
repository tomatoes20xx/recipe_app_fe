import "dart:async";

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:tutorial_coach_mark/tutorial_coach_mark.dart";
import "../api/api_client.dart";
import "../analytics/analytics_api.dart";
import "../auth/auth_controller.dart";
import "../auth/require_account.dart";
import "../constants/cuisines.dart";
import "../constants/dietary_preferences.dart";
import "../constants/enums.dart";
import "../constants/recipe_categories.dart";
import "../localization/app_localizations.dart";
import "../theme/app_tokens.dart";
import "../theme/token_input.dart";
import "../recipes/recipe_detail_screen.dart";
import "../search/search_api.dart";
import "../search/search_filters.dart";
import "../search/search_history_storage.dart";
import "../search/search_models.dart";
import "../search/unified_search_controller.dart";
import "../services/app_tour_service.dart";
import "../shopping/shopping_list_controller.dart";
import "../users/user_api.dart";
import "../users/user_models.dart";
import "../utils/error_utils.dart";
import "../utils/ui_utils.dart";
import "../widgets/common/recipe_grid_tile.dart";
import "../widgets/common/skeletons.dart";
import "../widgets/common/user_list_tile.dart";
import "../widgets/common/common_widgets.dart";
import "../widgets/empty_state_widget.dart";
import "../widgets/search/search_notice.dart";
import "pantry_search_screen.dart";
import "profile_screen.dart";

/// The Search tab. A switch on top chooses between looking up a recipe by name
/// and finding one by the ingredients at home ([PantrySearchScreen]).
class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.apiClient,
    required this.shoppingListController,
    this.auth,
    this.searchQuery,
    this.focusRequests,
  });

  final ApiClient apiClient;
  final ShoppingListController shoppingListController;
  final AuthController? auth;
  final String? searchQuery;

  /// Each change focuses the search box ("Find people").
  final ValueListenable<int>? focusRequests;

  @override
  State<SearchScreen> createState() => SearchScreenState();
}

/// Public so the shell can run the tour here.
class SearchScreenState extends State<SearchScreen> with SingleTickerProviderStateMixin {
  late final AnalyticsApi analyticsApi;
  late final UnifiedSearchController searchController;
  late final UserApi userApi;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchTextController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final GlobalKey _switchKey = GlobalKey();
  final GlobalKey<PantrySearchScreenState> _pantryKey = GlobalKey();
  TutorialCoachMark? _switchTip;

  /// The side the switch is on.
  bool _byIngredients = false;

  /// Moves the switch and both sides together: 0 by name, 1 by ingredients.
  late final AnimationController _sidePosition =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 320));

  /// The query whose ingredients are already on the ingredients side.
  String? _carriedQuery;

  /// Searches run while typing, this long after the last keystroke.
  static const _typingDelay = Duration(milliseconds: 350);
  Timer? _typingTimer;

  String? _lastSearchedQuery;

  /// A query searched while typing but not yet counted in analytics: it is
  /// counted on submit or when a result is opened, not on every pause.
  String? _untrackedQuery;
  Map<String, dynamic>? _untrackedFilters;

  @override
  void initState() {
    super.initState();
    analyticsApi = AnalyticsApi(widget.apiClient);
    userApi = UserApi(widget.apiClient);
    searchController = UnifiedSearchController(
      searchApi: SearchApi(widget.apiClient),
      userApi: userApi,
      historyStorage: SearchHistoryStorage(),
    );
    searchController.addListener(_onSearchChanged);
    searchController.loadRecentSearches();

    _scrollController.addListener(_onScroll);
    widget.focusRequests?.addListener(_focusSearch);

    if (widget.searchQuery != null && widget.searchQuery!.isNotEmpty) {
      _performSearch(widget.searchQuery!);
    }
  }

  @override
  void didUpdateWidget(SearchScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchQuery != oldWidget.searchQuery) {
      _performSearch(widget.searchQuery ?? "");
    }
  }

  void _onSearchChanged() {
    if (!mounted) return;
    setState(() {});
    // The switch was flipped before the search came back.
    _carryOver();
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >
            _scrollController.position.maxScrollExtent - 300) {
      searchController.loadMoreRecipes();
    }
  }

  Future<void> _handleFollowToggle(UserSearchResult user) async {
    final auth = widget.auth;
    if (auth == null) return;
    final newFollowing = !user.viewerIsFollowing;
    if (!await requireVerifiedAccount(context, auth, AccountReason.follow)) return;
    if (!mounted) return;

    try {
      await searchController.toggleFollow(user.username);
      if (mounted) {
        final localizations = AppLocalizations.of(context);
        ErrorUtils.showSuccess(
          context,
          newFollowing
              ? (localizations?.nowFollowingUser(user.username) ?? "Now following ${user.username}")
              : (localizations?.unfollowedUser(user.username) ?? "Unfollowed ${user.username}"),
        );
      }
    } catch (e) {
      if (mounted && !await handleAuthError(context, auth, e, AccountReason.follow) && mounted) {
        ErrorUtils.showError(context, e);
      }
    }
  }

  void _setSide({required bool byIngredients}) {
    if (byIngredients == _byIngredients) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _byIngredients = byIngredients);
    _sidePosition.animateTo(byIngredients ? 1 : 0, curve: Curves.easeInOutCubic);
  }

  void _onSwitched(bool byIngredients) {
    _setSide(byIngredients: byIngredients);
    if (!byIngredients) return;
    _carryOver();
    _pantryKey.currentState?.showFirstTip();
  }

  /// Brings ingredients typed in the search box along to the ingredients
  /// side, once per query.
  void _carryOver() {
    final query = searchController.currentQuery;
    final ingredients = searchController.ingredients;
    if (!_byIngredients || query == null || query == _carriedQuery || ingredients.isEmpty) return;
    // Several words for one ingredient can be a dish too ("შემწვარი კარტოფილი").
    if (ingredients.length == 1 && ingredients.first.contains(" ")) return;
    _carriedQuery = query;
    _pantryKey.currentState?.add(ingredients);
  }

  /// From the notice: the same search, on the ingredients side.
  void _searchByIngredients() {
    _carriedQuery = searchController.currentQuery;
    _setSide(byIngredients: true);
    _pantryKey.currentState?.searchFor(searchController.ingredients, fromSearchBox: true);
  }

  /// A dish typed as an ingredient: looks it up by name.
  void _searchDish(String dish) {
    _setSide(byIngredients: false);
    _searchTextController.text = dish;
    _performSearch(dish);
  }

  /// The tour on this tab, from a clean search: recipes for [ingredients] and
  /// a tip there. Completes with whether to go on to [showSwitchTip].
  Future<bool> startPantryTour(List<String> ingredients) async {
    _typingTimer?.cancel();
    _searchTextController.clear();
    _lastSearchedQuery = null;
    searchController.clear();
    _setSide(byIngredients: true);
    return await _pantryKey.currentState?.runTour(ingredients) ?? false;
  }

  /// The tour's last step: where to find the pantry search again.
  Future<void> showSwitchTip() async {
    if (!mounted) return;
    final localizations = AppLocalizations.of(context);
    final done = Completer<void>();
    _switchTip = AppTourService.showTip(
      context,
      target: _switchKey,
      title: localizations?.tourDoneTitle ?? "You're all set",
      description: localizations?.tourDoneDescription ?? "You can always search by ingredients here.",
      onDone: () {
        _switchTip = null;
        if (!done.isCompleted) done.complete();
      },
    );
    await done.future;
  }

  /// Back on the ingredients side closes a tip, or returns to the name side.
  void _onBack() {
    if (_switchTip != null) {
      _switchTip!.finish();
    } else if (!(_pantryKey.currentState?.closeTip() ?? false)) {
      _setSide(byIngredients: false);
    }
  }

  /// A second tap on the Search tab.
  void onTabReselected() {
    if (_byIngredients) {
      _pantryKey.currentState?.scrollToTop();
    } else {
      _focusSearch();
    }
  }

  void _focusSearch() {
    if (!mounted) return;
    if (_byIngredients) {
      _setSide(byIngredients: false);
      // The box can't take focus before its side is on screen.
      WidgetsBinding.instance.addPostFrameCallback((_) => _focusSearch());
      return;
    }
    _searchFocus.requestFocus();
    if (_scrollController.hasClients) {
      _scrollController.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    }
  }

  void _onQueryChanged(String value) {
    _typingTimer?.cancel();
    final query = value.trim();
    if (query.isEmpty) {
      // Back to recent searches.
      _lastSearchedQuery = null;
      _carriedQuery = null;
      searchController.clear();
      return;
    }
    _typingTimer = Timer(_typingDelay, () {
      if (mounted) _performSearch(query, track: false);
    });
  }

  void _onSubmitted(String value) {
    _typingTimer?.cancel();
    final query = value.trim();
    if (query.isEmpty) return;
    if (query == _lastSearchedQuery) {
      // Already searched while typing: just count it.
      _trackPending();
    } else {
      _performSearch(query);
    }
  }

  /// Counts a query searched while typing once the user commits to it.
  void _trackPending() {
    final query = _untrackedQuery;
    if (query == null) return;
    analyticsApi.trackSearch(query: query, filters: _untrackedFilters);
    _untrackedQuery = null;
    _untrackedFilters = null;
  }

  /// Opening a result: save the query to history and count it.
  void _commitQuery() {
    _trackPending();
    searchController.commitCurrentQueryToHistory();
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _sidePosition.dispose();
    widget.focusRequests?.removeListener(_focusSearch);
    _searchFocus.dispose();
    _scrollController.dispose();
    _searchTextController.dispose();
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.dispose();
  }

  Future<void> _performSearch(String query, {bool saveToHistory = false, bool track = true}) async {
    final trimmedQuery = query.trim();

    if (trimmedQuery.isEmpty) {
      _lastSearchedQuery = null;
      searchController.clear();
      return;
    }

    // Require at least 2 characters to search
    if (trimmedQuery.length < 2) {
      return;
    }

    // Avoid re-searching the same query
    if (trimmedQuery == _lastSearchedQuery) {
      return;
    }

    final filters = searchController.recipeFilters;
    final filterData = <String, dynamic>{};
    if (filters.cuisine != null && filters.cuisine!.isNotEmpty) {
      filterData["cuisine"] = filters.cuisine;
    }
    if (filters.tags.isNotEmpty) {
      filterData["tags"] = filters.tags;
    }
    if (filters.ingredients.isNotEmpty) {
      filterData["ingredients"] = filters.ingredients;
    }
    if (filters.cookingTimeMin != null) {
      filterData["cooking_time_min"] = filters.cookingTimeMin;
    }
    if (filters.cookingTimeMax != null) {
      filterData["cooking_time_max"] = filters.cookingTimeMax;
    }
    if (filters.difficulty != null) {
      filterData["difficulty"] = filters.difficulty!.apiValue;
    }

    if (track) {
      analyticsApi.trackSearch(
        query: trimmedQuery,
        filters: filterData.isEmpty ? null : filterData,
      );
      _untrackedQuery = null;
      _untrackedFilters = null;
    } else {
      _untrackedQuery = trimmedQuery;
      _untrackedFilters = filterData.isEmpty ? null : filterData;
    }

    _lastSearchedQuery = trimmedQuery;
    await searchController.search(trimmedQuery, saveToHistory: saveToHistory);
    // A failed search must not block submitting the same text again.
    if (searchController.error != null &&
        searchController.currentQuery == trimmedQuery &&
        _lastSearchedQuery == trimmedQuery) {
      _lastSearchedQuery = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return PopScope(
      // The other tabs stay mounted too: only the visible one handles Back.
      canPop: !_byIngredients || !Visibility.of(context),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onBack();
      },
      child: Scaffold(
        appBar: AppBar(
          // Bottom-nav tab root: 20px title, like the Profile tab.
          titleTextStyle: Theme.of(context).appBarTheme.titleTextStyle?.copyWith(fontSize: 20),
          title: Text(localizations?.search ?? "Search"),
          automaticallyImplyLeading: false,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: _SideSwitch(
                key: _switchKey,
                byIngredients: _byIngredients,
                position: _sidePosition,
                onChanged: _onSwitched,
              ),
            ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildSide(byIngredients: false, child: _buildNameSide()),
                  _buildSide(
                    byIngredients: true,
                    child: PantrySearchScreen(
                      key: _pantryKey,
                      apiClient: widget.apiClient,
                      auth: widget.auth,
                      shoppingListController: widget.shoppingListController,
                      onSearchDish: _searchDish,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// One side below the switch. The old one fades out and then the new one
  /// fades in, both moving a little the way the switch does. Hidden, it keeps
  /// its state.
  Widget _buildSide({required bool byIngredients, required Widget child}) {
    final active = byIngredients == _byIngredients;
    return AnimatedBuilder(
      animation: _sidePosition,
      child: child,
      builder: (context, child) {
        final shown = byIngredients ? _sidePosition.value : 1 - _sidePosition.value;
        return Visibility(
          visible: active || shown > 0,
          maintainState: true,
          maintainAnimation: true,
          child: IgnorePointer(
            ignoring: !active,
            child: Opacity(
              opacity: (shown * 2 - 1).clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset((1 - shown) * (byIngredients ? 40 : -40), 0),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNameSide() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 4),
          child: Row(
            children: [
              Expanded(
                child: TokenSearchField(
                  controller: _searchTextController,
                  focusNode: _searchFocus,
                  hintText: AppLocalizations.of(context)?.searchNameHint ?? "e.g. khachapuri, satsivi",
                  textInputAction: TextInputAction.search,
                  // Results appear while typing (debounced); Enter searches now.
                  onChanged: _onQueryChanged,
                  onSubmitted: _onSubmitted,
                ),
              ),
              _buildFiltersButton(),
            ],
          ),
        ),
        Expanded(child: _buildBody()),
      ],
    );
  }

  Widget _buildBody() {
    if (searchController.currentQuery == null ||
        searchController.currentQuery!.isEmpty) {
      return _buildRecentSearches();
    }

    if (searchController.isLoading &&
        searchController.users.isEmpty &&
        searchController.recipes.isEmpty) {
      return const SingleChildScrollView(child: RecipeRowSkeleton());
    }

    if (searchController.error != null &&
        searchController.users.isEmpty &&
        searchController.recipes.isEmpty) {
      return ErrorStateWidget(
        message:
            ErrorUtils.getUserFriendlyMessage(searchController.error!, context),
        onRetry: () {
          searchController.search(searchController.currentQuery!);
        },
      );
    }

    return _buildGroupedResults();
  }

  Widget _buildRecentSearches() {
    final localizations = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (searchController.recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  localizations?.recentSearches ?? "Recent searches",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTokens.of(context).ink2),
                ),
                TextButton(
                  onPressed: () => searchController.clearHistory(),
                  child: Text(localizations?.clearAll ?? "Clear all"),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              children: searchController.recentSearches.map((query) {
                return TokenChip(
                  label: query,
                  icon: Icons.history_rounded,
                  onDeleted: () => searchController.removeFromHistory(query),
                  onTap: () {
                    // Show the query in the box (with its clear button), then search it.
                    _searchTextController.text = query;
                    _performSearch(query, saveToHistory: true);
                  },
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildGroupedResults() {
    final hasUsers = searchController.users.isNotEmpty;
    final hasRecipes = searchController.recipes.isNotEmpty;
    final localizations = AppLocalizations.of(context);
    // With users on screen, a recipe reload (filter change) or a recipe error
    // still needs its own section; otherwise recipes would just vanish.
    final recipesLoading = searchController.isLoading && !hasRecipes;
    final recipesError = searchController.error != null && !hasRecipes;
    // One ingredient is a fair search by name; a list of them isn't.
    final notice = searchController.ingredients.length < 2
        ? null
        : Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _IngredientsNotice(onTap: _searchByIngredients),
          );

    if (!hasUsers && !hasRecipes) {
      final empty = EmptyStateWidget(
        icon: Icons.search_off,
        title: localizations?.noResultsFound ?? "No results found",
        description:
            localizations?.tryDifferentSearch ?? "Try a different search query",
        actionLabel: searchController.recipeFilters.hasActiveFilters
            ? (localizations?.clearFilters ?? "Clear filters")
            : null,
        actionIcon: Icons.filter_alt_off_outlined,
        onAction: searchController.recipeFilters.hasActiveFilters
            ? () => searchController.updateFilters(RecipeSearchFilters())
            : null,
      );
      if (notice == null) return empty;
      return ListView(children: [notice, const SizedBox(height: 48), empty]);
    }

    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        if (notice != null) SliverToBoxAdapter(child: notice),
        if (hasUsers) ...[
          SliverToBoxAdapter(
            child: _buildSectionHeader(
              localizations?.users ?? "Users",
              showAction: searchController.usersHasMore,
              actionWidget: TextButton(
                onPressed: () => searchController.loadMoreUsers(),
                child: Text(localizations?.seeAll ?? "See all"),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index >= searchController.users.length) {
                  return searchController.isLoadingMoreUsers
                      ? const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : null;
                }
                return _buildUserCard(searchController.users[index]);
              },
              childCount: searchController.users.length +
                  (searchController.isLoadingMoreUsers ? 1 : 0),
            ),
          ),
        ],
        if (hasRecipes || recipesLoading || recipesError) ...[
          SliverToBoxAdapter(
            child: _buildSectionHeader(
              localizations?.recipes ?? "Recipes",
            ),
          ),
          if (searchController.correctedQuery != null)
            SliverToBoxAdapter(
              child: SearchNotice(
                localizations?.searchShowingResultsFor(searchController.correctedQuery!) ??
                    "Showing results for “${searchController.correctedQuery}”",
              ),
            ),
          if (searchController.relaxedResults)
            SliverToBoxAdapter(
              child: SearchNotice(
                localizations?.searchNoExactMatches ??
                    "No exact matches — showing similar recipes",
              ),
            ),
          if (recipesLoading)
            const SliverToBoxAdapter(child: RecipeRowSkeleton(count: 3))
          else if (recipesError)
            SliverToBoxAdapter(
              child: ErrorStateWidget(
                message: ErrorUtils.getUserFriendlyMessage(searchController.error!, context),
                onRetry: () => searchController.updateFilters(searchController.recipeFilters),
              ),
            ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index >= searchController.recipes.length) {
                  return searchController.isLoadingMoreRecipes
                      ? const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : null;
                }
                return _buildRecipeCard(searchController.recipes[index]);
              },
              childCount: searchController.recipes.length +
                  (searchController.isLoadingMoreRecipes ? 1 : 0),
            ),
          ),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }

  Widget _buildSectionHeader(String title,
      {bool showAction = false, Widget? actionWidget}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTokens.of(context).ink),
          ),
          if (showAction && actionWidget != null) actionWidget,
        ],
      ),
    );
  }

  Widget _buildFiltersButton() {
    return IconButton(
      icon: Stack(
        children: [
          const Icon(Icons.tune),
          if (searchController.recipeFilters.hasActiveFilters)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
      tooltip: AppLocalizations.of(context)?.filters ?? "Filters",
      onPressed: () => _showFilterBottomSheet(context),
    );
  }

  Widget _buildUserCard(UserSearchResult user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: UserListTile(
        username: user.username,
        displayName: user.displayName,
        avatarUrl: user.avatarUrl,
        trailing: widget.auth != null && !user.viewerIsMe
            ? FollowButton(isFollowing: user.viewerIsFollowing, onTap: () => _handleFollowToggle(user))
            : null,
        onTap: () {
          // Save search to history (and count it) when user taps a result
          _commitQuery();
          if (widget.auth != null) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  auth: widget.auth!,
                  apiClient: widget.apiClient,
                  shoppingListController: widget.shoppingListController,
                  username: user.username,
                ),
              ),
            );
          }
        },
      ),
    );
  }

  /// Photo, title, then author and time, on a `card` row like the user rows.
  Widget _buildRecipeCard(SearchResult recipe) {
    final t = AppTokens.of(context);
    final l = AppLocalizations.of(context);
    final author = recipe.authorDisplayName?.trim().isNotEmpty == true
        ? recipe.authorDisplayName!.trim()
        : recipe.authorUsername;
    final time = formatCookingTime(l, recipe.cookingTimeMin, recipe.cookingTimeMax);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Material(
        color: t.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: t.line)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            // Save search to history (and count it) when user taps a result
            _commitQuery();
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
          },
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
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
                      Text(
                        [author, ?time].join(" · "),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: t.ink2),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, size: 20, color: t.ink2),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showAppBottomSheet(
      context: context,
      builder: (context) => _FilterBottomSheet(
        filters: searchController.recipeFilters,
        onApply: (filters) {
          searchController.updateFilters(filters);

          final filterData = <String, dynamic>{};
          if (filters.cuisine != null && filters.cuisine!.isNotEmpty) {
            filterData["cuisine"] = filters.cuisine;
          }
          if (filters.tags.isNotEmpty) {
            filterData["tags"] = filters.tags;
          }
          if (filters.ingredients.isNotEmpty) {
            filterData["ingredients"] = filters.ingredients;
          }
          if (filters.cookingTimeMin != null) {
            filterData["cooking_time_min"] = filters.cookingTimeMin;
          }
          if (filters.cookingTimeMax != null) {
            filterData["cooking_time_max"] = filters.cookingTimeMax;
          }
          if (filters.difficulty != null) {
            filterData["difficulty"] = filters.difficulty!.apiValue;
          }

          if (filterData.isNotEmpty) {
            analyticsApi.trackFilterApplied(filterData);
          }

          Navigator.of(context).pop();
        },
        onClear: () {
          searchController.updateFilters(RecipeSearchFilters());
        },
      ),
    );
  }
}

class _FilterBottomSheet extends StatefulWidget {
  const _FilterBottomSheet({
    required this.filters,
    required this.onApply,
    required this.onClear,
  });

  final RecipeSearchFilters filters;
  final ValueChanged<RecipeSearchFilters> onApply;
  final VoidCallback onClear;

  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  late RecipeSearchFilters _currentFilters;
  final _cuisineController = TextEditingController();
  final _tagController = TextEditingController();
  final _ingredientController = TextEditingController();
  final _cookingTimeMinController = TextEditingController();
  final _cookingTimeMaxController = TextEditingController();
  final List<String> _selectedTags = [];
  final List<String> _selectedIngredients = [];
  String? _cookingTimeError;

  @override
  void initState() {
    super.initState();
    _currentFilters = widget.filters;
    _cuisineController.text = widget.filters.cuisine ?? "";
    _selectedTags.addAll(widget.filters.tags);
    _selectedIngredients.addAll(widget.filters.ingredients);
    _cookingTimeMinController.text =
        widget.filters.cookingTimeMin?.toString() ?? "";
    _cookingTimeMaxController.text =
        widget.filters.cookingTimeMax?.toString() ?? "";
  }

  void _clearAllFilters() {
    setState(() {
      _currentFilters = RecipeSearchFilters();
      _cuisineController.clear();
      _selectedTags.clear();
      _selectedIngredients.clear();
      _cookingTimeMinController.clear();
      _cookingTimeMaxController.clear();
      _cookingTimeError = null;
    });
    widget.onClear();
  }

  @override
  void dispose() {
    _cuisineController.dispose();
    _tagController.dispose();
    _ingredientController.dispose();
    _cookingTimeMinController.dispose();
    _cookingTimeMaxController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    final cookingTimeMin = _cookingTimeMinController.text.trim().isEmpty
        ? null
        : int.tryParse(_cookingTimeMinController.text.trim());
    final cookingTimeMax = _cookingTimeMaxController.text.trim().isEmpty
        ? null
        : int.tryParse(_cookingTimeMaxController.text.trim());

    if (cookingTimeMin != null &&
        cookingTimeMax != null &&
        cookingTimeMin > cookingTimeMax) {
      final localizations = AppLocalizations.of(context);
      setState(() {
        _cookingTimeError = localizations?.minTimeCannotBeGreater ??
            "Minimum time cannot be greater than maximum time";
      });
      ErrorUtils.showError(
          context,
          localizations?.minCookingTimeCannotBeGreater ??
              "Minimum cooking time cannot be greater than maximum time");
      return;
    }

    setState(() {
      _cookingTimeError = null;
    });

    final filters = RecipeSearchFilters(
      cuisine: _cuisineController.text.trim().isEmpty
          ? null
          : _cuisineController.text.trim(),
      tags: _selectedTags,
      ingredients: _selectedIngredients,
      cookingTimeMin: cookingTimeMin,
      cookingTimeMax: cookingTimeMax,
      difficulty: _currentFilters.difficulty,
    );
    widget.onApply(filters);
  }

  void _addTag() {
    final tag = _tagController.text.trim();
    if (tag.isNotEmpty && !_selectedTags.contains(tag)) {
      setState(() {
        _selectedTags.add(tag);
        _tagController.clear();
      });
    }
  }

  void _removeTag(String tag) {
    setState(() {
      _selectedTags.remove(tag);
    });
  }

  void _addIngredient() {
    final ingredient = _ingredientController.text.trim();
    if (ingredient.isNotEmpty && !_selectedIngredients.contains(ingredient)) {
      setState(() {
        _selectedIngredients.add(ingredient);
        _ingredientController.clear();
      });
    }
  }

  void _removeIngredient(String ingredient) {
    setState(() {
      _selectedIngredients.remove(ingredient);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            borderRadius: sheetTopRadius,
          ),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: SheetHandle(),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Builder(
                    builder: (context) {
                      final localizations = AppLocalizations.of(context);
                      return Text(
                        localizations?.filters ?? "Filters",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTokens.of(context).ink),
                      );
                    },
                  ),
                  Builder(
                    builder: (context) {
                      final localizations = AppLocalizations.of(context);
                      return TextButton(
                        onPressed: _clearAllFilters,
                        child: Text(localizations?.clearAll ?? "Clear all"),
                      );
                    },
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(16),
                children: [
                  Builder(
                    builder: (context) {
                      final localizations = AppLocalizations.of(context);
                      return _FilterSection(
                        title: localizations?.cuisine ?? "Cuisine",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextField(
                              controller: _cuisineController,
                              decoration: tokenInputDecoration(AppTokens.of(context)).copyWith(
                                hintText: localizations?.cuisineExample ??
                                    "e.g., Italian, Mexican, Asian",
                                prefixIcon: const Icon(Icons.restaurant),
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 44,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: cuisineOptions.length,
                                separatorBuilder: (_, _) => const SizedBox(width: 8),
                                itemBuilder: (context, index) {
                                  final label = cuisineOptions[index].getLabel(localizations);
                                  final isSelected = _cuisineController.text == label;
                                  return TokenChip(
                                    label: label,
                                    selected: isSelected,
                                    onTap: () => setState(() {
                                      _cuisineController.text = isSelected ? "" : label;
                                    }),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Builder(
                    builder: (context) {
                      final localizations = AppLocalizations.of(context);
                      return _FilterSection(
                        title: localizations?.tags ?? "Tags",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 44,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: recipeCategories.length,
                                separatorBuilder: (_, _) => const SizedBox(width: 8),
                                itemBuilder: (context, index) {
                                  final category = recipeCategories[index];
                                  final label = category.getLabel(localizations);
                                  final isSelected = _selectedTags.contains(label);
                                  return TokenChip(
                                    label: label,
                                    icon: category.icon,
                                    selected: isSelected,
                                    onTap: () => setState(() {
                                      if (isSelected) {
                                        _selectedTags.remove(label);
                                      } else {
                                        _selectedTags.add(label);
                                      }
                                    }),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              localizations?.dietaryPreferences ?? "Dietary",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.6),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 44,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: dietaryPreferences.length,
                                separatorBuilder: (_, _) => const SizedBox(width: 8),
                                itemBuilder: (context, index) {
                                  final pref = dietaryPreferences[index];
                                  final label = pref.getLabel(localizations);
                                  final isSelected = _selectedTags.contains(label);
                                  return TokenChip(
                                    label: label,
                                    icon: pref.icon,
                                    selected: isSelected,
                                    onTap: () => setState(() {
                                      if (isSelected) {
                                        _selectedTags.remove(label);
                                      } else {
                                        _selectedTags.add(label);
                                      }
                                    }),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _tagController,
                                    decoration: tokenInputDecoration(AppTokens.of(context)).copyWith(
                                      hintText:
                                          localizations?.addTag ?? "Add a tag",
                                      prefixIcon:
                                          const Icon(Icons.label_outline),
                                    ),
                                    onSubmitted: (_) => _addTag(),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: _addTag,
                                  icon: const Icon(Icons.add_circle),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Theme.of(context)
                                        .colorScheme
                                        .primaryContainer,
                                  ),
                                ),
                              ],
                            ),
                            // Only show custom (non-predefined) tags below
                            if (_selectedTags.any((t) =>
                                !recipeCategories.any((c) => c.getLabel(localizations) == t) &&
                                !dietaryPreferences.any((d) => d.getLabel(localizations) == t))) ...[
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: _selectedTags
                                    .where((t) =>
                                        !recipeCategories
                                            .any((c) => c.getLabel(localizations) == t) &&
                                        !dietaryPreferences
                                            .any((d) => d.getLabel(localizations) == t))
                                    .map((tag) {
                                  return TokenChip(
                                    label: tag,
                                    selected: true,
                                    onDeleted: () => _removeTag(tag),
                                  );
                                }).toList(),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Builder(
                    builder: (context) {
                      final localizations = AppLocalizations.of(context);
                      return _FilterSection(
                        title: localizations?.ingredients ?? "Ingredients",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _ingredientController,
                                    decoration: tokenInputDecoration(AppTokens.of(context)).copyWith(
                                      hintText: localizations?.addTag
                                              .replaceAll("tag", "ingredient") ??
                                          "Add ingredient",
                                      prefixIcon: const Icon(
                                          Icons.shopping_cart_outlined),
                                    ),
                                    onSubmitted: (_) => _addIngredient(),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: _addIngredient,
                                  icon: const Icon(Icons.add_circle),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Theme.of(context)
                                        .colorScheme
                                        .primaryContainer,
                                  ),
                                ),
                              ],
                            ),
                            if (_selectedIngredients.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: _selectedIngredients.map((ingredient) {
                                  return TokenChip(
                                    label: ingredient,
                                    selected: true,
                                    onDeleted: () => _removeIngredient(ingredient),
                                  );
                                }).toList(),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Builder(
                    builder: (context) {
                      final localizations = AppLocalizations.of(context);
                      return _FilterSection(
                        title: localizations?.cookingTimeMinutes ??
                            "Cooking time (minutes)",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _cookingTimeMinController,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    decoration: tokenInputDecoration(AppTokens.of(context)).copyWith(
                                      labelText: localizations?.min ?? "Min",
                                      hintText: "0",
                                      prefixIcon:
                                          const Icon(Icons.timer_outlined),
                                    ),
                                    onChanged: (value) {
                                      if (_cookingTimeError != null) {
                                        setState(() {
                                          _cookingTimeError = null;
                                        });
                                      }
                                    },
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: TextField(
                                    controller: _cookingTimeMaxController,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    decoration: tokenInputDecoration(AppTokens.of(context)).copyWith(
                                      labelText: localizations?.max ?? "Max",
                                      hintText: "120",
                                      prefixIcon: const Icon(Icons.timer),
                                    ),
                                    onChanged: (value) {
                                      if (_cookingTimeError != null) {
                                        setState(() {
                                          _cookingTimeError = null;
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            if (_cookingTimeError != null) ...[
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.only(left: 12),
                                child: Text(
                                  _cookingTimeError!,
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.error,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Builder(
                    builder: (context) {
                      final localizations = AppLocalizations.of(context);
                      return _FilterSection(
                        title: localizations?.difficulty ?? "Difficulty",
                        child: Wrap(
                          spacing: 8,
                          children: [
                            for (final (value, label) in [
                              (Difficulty.easy, localizations?.easy ?? "Easy"),
                              (Difficulty.medium, localizations?.medium ?? "Medium"),
                              (Difficulty.hard, localizations?.hard ?? "Hard"),
                            ])
                              TokenChip(
                                label: label,
                                selected: _currentFilters.difficulty == value,
                                onTap: () => setState(() {
                                  _currentFilters = _currentFilters.copyWith(
                                    difficulty: _currentFilters.difficulty == value ? null : value,
                                  );
                                }),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                  onPressed: _applyFilters,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                  child: Text(
                      AppLocalizations.of(context)?.applyFilters ?? "Apply filters"),
                ),
              ),
            ),
          ],
        ),
        ),
        );
      },
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTokens.of(context).ink),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}

/// By name or by ingredients: two equal halves with a green pill that slides
/// to the chosen one.
class _SideSwitch extends StatelessWidget {
  const _SideSwitch({
    super.key,
    required this.byIngredients,
    required this.position,
    required this.onChanged,
  });

  final bool byIngredients;

  /// Where the pill is: 0 by name, 1 by ingredients.
  final Animation<double> position;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final l = AppLocalizations.of(context);

    Widget half({required bool value, required IconData icon, required String label}) {
      return Expanded(
        child: Semantics(
          button: true,
          selected: value == byIngredients,
          inMutuallyExclusiveGroup: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(value),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              // Shrinks instead of cutting the word off, e.g. with large text.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                // White here; the mask below gives the real color.
                child: Row(
                  children: [
                    Icon(icon, size: 18, color: Colors.white),
                    const SizedBox(width: 7),
                    Text(
                      label,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: t.line, borderRadius: BorderRadius.circular(16)),
      child: AnimatedBuilder(
        animation: position,
        builder: (context, labels) {
          final left = position.value / 2;
          return Stack(
            fit: StackFit.expand,
            children: [
              Align(
                alignment: Alignment(position.value * 2 - 1, 0),
                child: FractionallySizedBox(
                  widthFactor: 0.5,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: t.primary, borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              // Letters are white exactly where the pill is under them.
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: LinearGradient(
                  colors: [t.ink2, t.ink2, Colors.white, Colors.white, t.ink2, t.ink2],
                  stops: [0, left, left, left + 0.5, left + 0.5, 1],
                ).createShader,
                child: labels,
              ),
            ],
          );
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            half(value: false, icon: Icons.search_rounded, label: l?.searchByName ?? "By name"),
            half(value: true, icon: Icons.kitchen_outlined, label: l?.searchByIngredients ?? "By ingredients"),
          ],
        ),
      ),
    );
  }
}

/// Above the results of a search that is a list of ingredients: offers to
/// search by ingredients instead.
class _IngredientsNotice extends StatelessWidget {
  const _IngredientsNotice({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final l = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.soft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: t.brand, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: t.card, borderRadius: BorderRadius.circular(12)),
                child: Icon(Icons.kitchen_outlined, color: t.brandInk, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l?.searchNoticeTitle ?? "Do you have these at home?",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: t.ink),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l?.searchNoticeDescription ?? "We'll show you what you can cook and what's missing.",
                      style: TextStyle(fontSize: 13, height: 1.35, color: t.ink2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: FilledButton(
              onPressed: onTap,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      l?.searchNoticeAction ?? "Search by ingredients",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
