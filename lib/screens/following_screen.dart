import "package:flutter/material.dart";

import "../analytics/analytics_service.dart";
import "../api/api_client.dart";
import "../auth/auth_controller.dart";
import "../auth/require_account.dart";
import "../localization/app_localizations.dart";
import "../shopping/shopping_list_controller.dart";
import "../users/following_controller.dart";
import "../users/user_api.dart";
import "../users/user_models.dart";
import "../utils/error_utils.dart";
import "../widgets/common/common_widgets.dart";
import "../widgets/common/skeletons.dart";
import "../widgets/common/user_list_tile.dart";
import "../widgets/empty_state_widget.dart";
import "shell_navigation.dart";
import "profile_screen.dart";

class FollowingScreen extends StatefulWidget {
  const FollowingScreen({
    super.key,
    required this.username,
    required this.apiClient,
    required this.auth,
    required this.shoppingListController,
  });

  final String username;
  final ApiClient apiClient;
  final AuthController auth;
  final ShoppingListController shoppingListController;

  @override
  State<FollowingScreen> createState() => _FollowingScreenState();
}

class _FollowingScreenState extends State<FollowingScreen> {
  late final FollowingController controller;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    controller = FollowingController(
      userApi: UserApi(widget.apiClient),
      username: widget.username,
    );
    controller.addListener(_onChanged);
    _scrollController.addListener(() {
      if (_scrollController.hasClients &&
          _scrollController.position.pixels >
              _scrollController.position.maxScrollExtent - 300) {
        controller.loadMore();
      }
    });
    controller.loadInitial();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _scrollController.dispose();
    controller.removeListener(_onChanged);
    controller.dispose();
    super.dispose();
  }

  Future<void> _toggleFollow(UserSearchResult user) async {
    final oldFollowing = user.viewerIsFollowing;
    final newFollowing = !oldFollowing;
    final wasGuest = !widget.auth.isLoggedIn;
    if (!await requireVerifiedAccount(context, widget.auth, AccountReason.follow)) return;
    if (!mounted) return;
    // Rows were loaded as a guest; show the account's real follow state.
    if (wasGuest) controller.refresh();

    try {
      final userApi = UserApi(widget.apiClient);
      if (newFollowing) {
        await userApi.followUser(user.username);
        AnalyticsService().logFollow(user.username);
      } else {
        await userApi.unfollowUser(user.username);
        AnalyticsService().logUnfollow(user.username);
      }
      // Refresh the list to update follow status
      controller.refresh();
      if (mounted) {
        ErrorUtils.showSuccess(
          context,
          newFollowing
              ? (AppLocalizations.of(context)?.nowFollowingUser(user.username) ?? "Now following ${user.username}")
              : (AppLocalizations.of(context)?.unfollowedUser(user.username) ?? "Unfollowed ${user.username}"),
        );
      }
    } catch (e) {
      if (mounted &&
          !await handleAuthError(context, widget.auth, e, AccountReason.follow) &&
          mounted) {
        ErrorUtils.showError(context, e);
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Builder(
          builder: (context) {
            final localizations = AppLocalizations.of(context);
            return Text(localizations?.followingTitle ?? "Following");
          },
        ),
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (controller.isLoading && controller.items.isEmpty) {
      return const SingleChildScrollView(child: ListRowSkeleton(leadingSize: 44));
    }

    if (controller.isPrivate) {
      final localizations = AppLocalizations.of(context);
      return EmptyStateWidget(
        icon: Icons.lock_outline,
        title: localizations?.private ?? "Private",
        description: localizations?.thisUsersFollowingListIsPrivate ?? "This user's following list is private",
      );
    }

    if (controller.error != null && controller.items.isEmpty) {
      final localizations = AppLocalizations.of(context);
      final errorMessage = controller.error == "followingListPrivate"
          ? (localizations?.followingListPrivate ?? "This user's following list is private")
          : ErrorUtils.getUserFriendlyMessage(controller.error, context);
      return ErrorStateWidget(
        message: errorMessage,
        onRetry: () => controller.loadInitial(),
      );
    }

    if (controller.items.isEmpty) {
      return Builder(
        builder: (context) {
          final localizations = AppLocalizations.of(context);
          final isOwnList = widget.auth.me?["username"]?.toString() == widget.username;
          return EmptyStateWidget(
            icon: Icons.person_outline,
            title: localizations?.notFollowingAnyone ?? "Not following anyone",
            description: localizations?.thisUserIsntFollowingAnyoneYet ?? "This user isn't following anyone yet",
            actionLabel: isOwnList ? (localizations?.findPeople ?? "Find people") : null,
            actionIcon: Icons.person_search_outlined,
            onAction: isOwnList ? () => ShellNavigation.go(context, ShellRequest.searchFocus) : null,
          );
        },
      );
    }

    return ListView.builder(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      cacheExtent: 500,
      itemCount: controller.items.length + (controller.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= controller.items.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final user = controller.items[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: UserListTile(
            username: user.username,
            displayName: user.displayName,
            avatarUrl: user.avatarUrl,
            trailing: user.viewerIsMe
                ? null
                : FollowButton(
                    isFollowing: user.viewerIsFollowing,
                    onTap: () => _toggleFollow(user),
                  ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(
                    auth: widget.auth,
                    apiClient: widget.apiClient,
                    shoppingListController: widget.shoppingListController,
                    username: user.username,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
