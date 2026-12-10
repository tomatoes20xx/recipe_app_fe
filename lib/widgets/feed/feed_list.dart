import "package:flutter/material.dart";

import "../../analytics/analytics_service.dart";
import "../../api/api_client.dart";
import "../../auth/auth_controller.dart";
import "../../constants/enums.dart";
import "../../feed/feed_controller.dart";
import "../../localization/app_localizations.dart";
import "../../recipes/recipe_detail_screen.dart";
import "../../shopping/shopping_list_controller.dart";
import "../../utils/error_utils.dart";
import "../empty_state_widget.dart";
import "../native_ad_card_widget.dart";
import "feed_card.dart";
import "feed_card_skeleton.dart";

/// Feed list widget (scrollable list view)
class FeedList extends StatefulWidget {
  const FeedList({
    super.key,
    required this.feed,
    required this.controller,
    required this.apiClient,
    required this.auth,
    required this.shoppingListController,
    this.onActionCompleted,
  });

  final FeedController feed;
  final ScrollController controller;
  final ApiClient apiClient;
  final AuthController auth;
  final ShoppingListController shoppingListController;
  final VoidCallback? onActionCompleted;

  @override
  State<FeedList> createState() => _FeedListState();
}

class _FeedListState extends State<FeedList> {
  final Set<String> _renderedIds = {};

  @override
  void initState() {
    super.initState();
    widget.feed.addListener(_onFeedChanged);
  }

  @override
  void didUpdateWidget(FeedList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.feed != widget.feed) {
      oldWidget.feed.removeListener(_onFeedChanged);
      _renderedIds.clear();
      widget.feed.addListener(_onFeedChanged);
    }
  }

  @override
  void dispose() {
    widget.feed.removeListener(_onFeedChanged);
    super.dispose();
  }

  void _onFeedChanged() {
    if (widget.feed.isLoading) {
      _renderedIds.clear();
    }
  }

  void _markSeen(String id) {
    if (_renderedIds.add(id)) {
      widget.feed.addSeenIds([id]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final feed = widget.feed;
    if (feed.isLoading) {
      return ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 120),
        itemCount: 5, // Show 5 skeleton cards
        itemBuilder: (context, i) {
          return Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: i == 0 ? 16 : 7,
              bottom: 7,
            ),
            child: const FeedCardSkeleton(),
          );
        },
      );
    }

    if (feed.error != null && feed.items.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 120),
        children: [
          const SizedBox(height: 120),
          ErrorStateWidget(
            message: ErrorUtils.getUserFriendlyMessage(feed.error, context),
            onRetry: feed.loadInitial,
          ),
        ],
      );
    }

    // Calculate total items including ads (show ad every 5 items, starting after 3rd item)
    final adInterval = 5;
    final adStartIndex = 3;
    int getAdCount(int totalItems) {
      if (totalItems < adStartIndex) return 0;
      return ((totalItems - adStartIndex) / adInterval).floor() + 1;
    }

    final totalAdCount = getAdCount(feed.items.length);
    final totalItemCount = feed.items.length + totalAdCount + 1; // + footer

    bool isAdIndex(int index) {
      if (index < adStartIndex) return false;
      final adjustedIndex = index - adStartIndex;
      return adjustedIndex % (adInterval + 1) == 0;
    }

    int getRecipeIndex(int displayIndex) {
      int recipeIndex = 0;
      for (int i = 0; i < displayIndex; i++) {
        if (!isAdIndex(i)) {
          recipeIndex++;
        }
      }
      return recipeIndex;
    }

    if (feed.items.isEmpty && feed.nextCursor == null) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 120),
        children: [
          const SizedBox(height: 120),
          Builder(
            builder: (context) {
              final l = AppLocalizations.of(context);
              if (feed.sort == FeedSort.discovery) {
                return EmptyStateWidget(
                  icon: Icons.auto_awesome_rounded,
                  title: l?.feedDiscoveryEmptyTitle ?? "You're all caught up!",
                  description: l?.feedDiscoveryEmptySubtitle ?? "You've seen all recipes. Check back soon for new ones.",
                );
              }
              return EmptyStateWidget(
                icon: Icons.restaurant_menu_rounded,
                title: l?.noRecipesFound ?? "No recipes found",
              );
            },
          ),
        ],
      );
    }

    return ListView.builder(
      controller: widget.controller,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 120),
      cacheExtent: 100, // Further reduced to minimize simultaneous ad loading
      itemCount: totalItemCount,
      itemBuilder: (context, i) {
        // Footer
        if (i >= feed.items.length + totalAdCount) {
          if (feed.isLoadingMore) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            );
          }
          if (feed.nextCursor == null) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Builder(
                builder: (context) {
                  final localizations = AppLocalizations.of(context);
                  return Center(
                    child: Text(
                      localizations?.noMoreItems ?? "No more items",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                          ),
                    ),
                  );
                },
              ),
            );
          }
          return const SizedBox(height: 60);
        }

        // Check if this index should show an ad
        if (isAdIndex(i)) {
          return Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: i == 0 ? 16 : 8,
              bottom: 8,
            ),
            child: NativeAdCardWidget(adIndex: i),
          );
        }

        // Get the actual recipe index
        final recipeIndex = getRecipeIndex(i);
        if (recipeIndex >= feed.items.length) {
          return const SizedBox.shrink();
        }

        final item = feed.items[recipeIndex];
        _markSeen(item.id);
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: i == 0 ? 16 : 7,
            bottom: 7,
          ),
          // RepaintBoundary prevents repaints from propagating to/from this widget,
          // improving scroll performance for complex cards with images
          child: RepaintBoundary(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () async {
                  AnalyticsService().logFeedCardTap(item.id, position: recipeIndex);
                  final result = await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => RecipeDetailScreen(
                        recipeId: item.id,
                        seed: RecipeSeed.fromFeedItem(item),
                        apiClient: widget.apiClient,
                        auth: widget.auth,
                        shoppingListController: widget.shoppingListController,
                      ),
                    ),
                  );
                  // If result contains updated comment count, update the feed item
                  if (result != null && result is int) {
                    feed.updateCommentCount(item.id, result);
                  }
                },
                child: FeedCard(
                  item: item,
                  sort: feed.sort,
                  feed: feed,
                  apiClient: widget.apiClient,
                  auth: widget.auth,
                  shoppingListController: widget.shoppingListController,
                  onActionCompleted: widget.onActionCompleted,
                  position: recipeIndex,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
