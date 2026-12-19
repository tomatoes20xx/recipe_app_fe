import "package:flutter/material.dart";

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale("en"),
    Locale("ka"), // Georgian
  ];

  // App title
  String get appTitle => _localizedValues[locale.languageCode]?["appTitle"] ?? "Yummy";

  // Auth screens
  String get login => _localizedValues[locale.languageCode]?["login"] ?? "Login";
  String get signUp => _localizedValues[locale.languageCode]?["signUp"] ?? "Sign up";
  String get email => _localizedValues[locale.languageCode]?["email"] ?? "Email";
  String get emailHint => _localizedValues[locale.languageCode]?["emailHint"] ?? "Enter your email";
  String get password => _localizedValues[locale.languageCode]?["password"] ?? "Password";
  String get passwordHint => _localizedValues[locale.languageCode]?["passwordHint"] ?? "Enter your password";
  String get createAccount => _localizedValues[locale.languageCode]?["createAccount"] ?? "Create account";
  String get createYourAccount => _localizedValues[locale.languageCode]?["createYourAccount"] ?? "Create your account";
  String get alreadyHaveAccount => _localizedValues[locale.languageCode]?["alreadyHaveAccount"] ?? "Already have an account?";
  String get username => _localizedValues[locale.languageCode]?["username"] ?? "Username";
  String get displayName => _localizedValues[locale.languageCode]?["displayName"] ?? "Display name (optional)";
  String get passwordMin => _localizedValues[locale.languageCode]?["passwordMin"] ?? "Password (min 8)";
  String get continueWithGoogle => _localizedValues[locale.languageCode]?["continueWithGoogle"] ?? "Continue with Google";
  String get orContinue => _localizedValues[locale.languageCode]?["orContinue"] ?? "or continue";
  String get rememberMe => _localizedValues[locale.languageCode]?["rememberMe"] ?? "Remember me";
  String get forgotPassword => _localizedValues[locale.languageCode]?["forgotPassword"] ?? "Forgot password?";
  String get forgotPasswordComingSoon => _localizedValues[locale.languageCode]?["forgotPasswordComingSoon"] ?? "Forgot password feature coming soon!";
  String get dontHaveAccount => _localizedValues[locale.languageCode]?["dontHaveAccount"] ?? "Don't have an account?";
  String get googleSignInFailed => _localizedValues[locale.languageCode]?["googleSignInFailed"] ?? "Google Sign-In failed. Please try again.";
  String get showPassword => _localizedValues[locale.languageCode]?["showPassword"] ?? "Show password";
  String get hidePassword => _localizedValues[locale.languageCode]?["hidePassword"] ?? "Hide password";
  String get appTagline => _localizedValues[locale.languageCode]?["appTagline"] ?? "Your Recipe Journey";

  // Navigation & Tooltips
  String get home => _localizedValues[locale.languageCode]?["home"] ?? "Home";
  String get createRecipe => _localizedValues[locale.languageCode]?["createRecipe"] ?? "Create recipe";
  String get notifications => _localizedValues[locale.languageCode]?["notifications"] ?? "Notifications";
  String get markAllRead => _localizedValues[locale.languageCode]?["markAllRead"] ?? "Mark all read";
  String get allNotifications => _localizedValues[locale.languageCode]?["allNotifications"] ?? "All notifications";
  String get unreadOnly => _localizedValues[locale.languageCode]?["unreadOnly"] ?? "Unread only";
  String get clearAllNotifications => _localizedValues[locale.languageCode]?["clearAllNotifications"] ?? "Clear all notifications";
  String get notificationDeleted => _localizedValues[locale.languageCode]?["notificationDeleted"] ?? "Notification deleted";
  String get clearAllNotificationsTitle => _localizedValues[locale.languageCode]?["clearAllNotificationsTitle"] ?? "Clear all notifications?";
  String get clearAllNotificationsMessage => _localizedValues[locale.languageCode]?["clearAllNotificationsMessage"] ?? "Are you sure you want to delete all notifications? This action cannot be undone.";
  String get notificationsCleared => _localizedValues[locale.languageCode]?["notificationsCleared"] ?? "Cleared {count} notification(s)";

  // Notification messages
  String notificationFollowed(String name) => _localizedValues[locale.languageCode]?["notificationFollowed"]?.replaceAll("{name}", name) ?? "$name started following you";
  String notificationLiked(String name) => _localizedValues[locale.languageCode]?["notificationLiked"]?.replaceAll("{name}", name) ?? "$name liked your recipe";
  String notificationLikedRecipe(String name, String recipe) => _localizedValues[locale.languageCode]?["notificationLikedRecipe"]?.replaceAll("{name}", name).replaceAll("{recipe}", recipe) ?? "$name liked \"$recipe\"";
  String notificationCommented(String name) => _localizedValues[locale.languageCode]?["notificationCommented"]?.replaceAll("{name}", name) ?? "$name commented on your recipe";
  String notificationCommentedRecipe(String name, String recipe) => _localizedValues[locale.languageCode]?["notificationCommentedRecipe"]?.replaceAll("{name}", name).replaceAll("{recipe}", recipe) ?? "$name commented on \"$recipe\"";
  String notificationBookmarked(String name) => _localizedValues[locale.languageCode]?["notificationBookmarked"]?.replaceAll("{name}", name) ?? "$name bookmarked your recipe";
  String notificationBookmarkedRecipe(String name, String recipe) => _localizedValues[locale.languageCode]?["notificationBookmarkedRecipe"]?.replaceAll("{name}", name).replaceAll("{recipe}", recipe) ?? "$name bookmarked \"$recipe\"";
  String notificationPostedRecipe(String name, String recipe) => _localizedValues[locale.languageCode]?["notificationPostedRecipe"]?.replaceAll("{name}", name).replaceAll("{recipe}", recipe) ?? "$name posted \"$recipe\"";
  String notificationSharedRecipe(String name, String recipe) => _localizedValues[locale.languageCode]?["notificationSharedRecipe"]?.replaceAll("{name}", name).replaceAll("{recipe}", recipe) ?? "$name shared \"$recipe\" with you";
  String notificationSharedShoppingList(String name) => _localizedValues[locale.languageCode]?["notificationSharedShoppingList"]?.replaceAll("{name}", name) ?? "$name shared a shopping list with you";

  String get search => _localizedValues[locale.languageCode]?["search"] ?? "Search";
  String get logout => _localizedValues[locale.languageCode]?["logout"] ?? "Logout";
  String get logoutConfirmation => _localizedValues[locale.languageCode]?["logoutConfirmation"] ?? "Are you sure you want to log out?";

  // Common UI
  String get recent => _localizedValues[locale.languageCode]?["recent"] ?? "Recent";
  String get top => _localizedValues[locale.languageCode]?["top"] ?? "Top";
  String get sortBy => _localizedValues[locale.languageCode]?["sortBy"] ?? "Sort by";
  String get retry => _localizedValues[locale.languageCode]?["retry"] ?? "Retry";
  String get cancel => _localizedValues[locale.languageCode]?["cancel"] ?? "Cancel";
  String get delete => _localizedValues[locale.languageCode]?["delete"] ?? "Delete";
  String get add => _localizedValues[locale.languageCode]?["add"] ?? "Add";
  String get save => _localizedValues[locale.languageCode]?["save"] ?? "Save";
  String get apply => _localizedValues[locale.languageCode]?["apply"] ?? "Apply";
  String get clearAll => _localizedValues[locale.languageCode]?["clearAll"] ?? "Clear all";
  String get applyFilters => _localizedValues[locale.languageCode]?["applyFilters"] ?? "Apply filters";

  // Feed scopes
  String get feedSortDiscovery => _localizedValues[locale.languageCode]?["feedSortDiscovery"] ?? "Discovery";
  // Home feed header, sort sheet and Profile tab
  String get feedTabForYou => _localizedValues[locale.languageCode]?["feedTabForYou"] ?? "For you";
  String get sortSheetTitle => _localizedValues[locale.languageCode]?["sortSheetTitle"] ?? "Sort";
  String get periodSheetTitle => _localizedValues[locale.languageCode]?["periodSheetTitle"] ?? "Period";
  String get sortDiscoveryDesc => _localizedValues[locale.languageCode]?["sortDiscoveryDesc"] ?? "Recipes you haven't seen yet";
  String get sortRecentDesc => _localizedValues[locale.languageCode]?["sortRecentDesc"] ?? "Most recently added";
  String get sortTopDesc => _localizedValues[locale.languageCode]?["sortTopDesc"] ?? "Most liked recipes";
  String get followingRecentDesc => _localizedValues[locale.languageCode]?["followingRecentDesc"] ?? "New recipes from people you follow";
  String get followingTopDesc => _localizedValues[locale.languageCode]?["followingTopDesc"] ?? "Their most liked recipes";
  String get streakKeepGoing => _localizedValues[locale.languageCode]?["streakKeepGoing"] ?? "Keep your streak going today";
  String get streakDoneToday => _localizedValues[locale.languageCode]?["streakDoneToday"] ?? "You cooked today. See you tomorrow!";
  String get streakStartTitle => _localizedValues[locale.languageCode]?["streakStartTitle"] ?? "Start a streak";
  String get streakStartBody => _localizedValues[locale.languageCode]?["streakStartBody"] ?? "Cook a recipe and tap “Made it!”. Your streak counts how many days in a row you cook.";
  String streakCardTitle(int n) => (_localizedValues[locale.languageCode]?["streakCardTitle"] ?? "{n}-day streak").replaceAll("{n}", n.toString());
  String get myRecipes => _localizedValues[locale.languageCode]?["myRecipes"] ?? "My recipes";

  String get feedDiscoveryEmptyTitle => _localizedValues[locale.languageCode]?["feedDiscoveryEmptyTitle"] ?? "You're all caught up!";
  String get feedDiscoveryEmptySubtitle => _localizedValues[locale.languageCode]?["feedDiscoveryEmptySubtitle"] ?? "You've seen all recipes. Check back soon for new ones.";
  String get seeRecipesFromEveryone => _localizedValues[locale.languageCode]?["seeRecipesFromEveryone"] ?? "See recipes from everyone";
  String get following => _localizedValues[locale.languageCode]?["following"] ?? "Following";
  String get seeRecipesFromPeopleYouFollow => _localizedValues[locale.languageCode]?["seeRecipesFromPeopleYouFollow"] ?? "See recipes from people you follow";
  String get popular => _localizedValues[locale.languageCode]?["popular"] ?? "Popular";
  String get mostPopularRecipes => _localizedValues[locale.languageCode]?["mostPopularRecipes"] ?? "Most popular recipes";
  String get trending => _localizedValues[locale.languageCode]?["trending"] ?? "Trending";
  String get trendingNow => _localizedValues[locale.languageCode]?["trendingNow"] ?? "Trending now";
  String get savedRecipes => _localizedValues[locale.languageCode]?["savedRecipes"] ?? "Saved recipes";
  String get viewYourBookmarkedRecipes => _localizedValues[locale.languageCode]?["viewYourBookmarkedRecipes"] ?? "View your bookmarked recipes";
  String get analyticsStatistics => _localizedValues[locale.languageCode]?["analyticsStatistics"] ?? "Analytics statistics";
  String get viewTrackingStatistics => _localizedValues[locale.languageCode]?["viewTrackingStatistics"] ?? "View tracking statistics";
  String get profile => _localizedValues[locale.languageCode]?["profile"] ?? "Profile";
  String get viewProfile => _localizedValues[locale.languageCode]?["viewProfile"] ?? "View your profile";

  // Time Periods
  String get allTime => _localizedValues[locale.languageCode]?["allTime"] ?? "All time";
  String get last30Days => _localizedValues[locale.languageCode]?["last30Days"] ?? "Last 30 days";
  String get last7Days => _localizedValues[locale.languageCode]?["last7Days"] ?? "Last 7 days";
  String get timePeriod => _localizedValues[locale.languageCode]?["timePeriod"] ?? "Time period";
  String get days => _localizedValues[locale.languageCode]?["days"] ?? "Days";
  String get windowDays => _localizedValues[locale.languageCode]?["windowDays"] ?? "Window days";
  String get oneDay => _localizedValues[locale.languageCode]?["oneDay"] ?? "1 day";
  String get threeDays => _localizedValues[locale.languageCode]?["threeDays"] ?? "3 days";
  String get sevenDays => _localizedValues[locale.languageCode]?["sevenDays"] ?? "7 days";
  String get fourteenDays => _localizedValues[locale.languageCode]?["fourteenDays"] ?? "14 days";
  String get thirtyDays => _localizedValues[locale.languageCode]?["thirtyDays"] ?? "30 days";
  String get listView => _localizedValues[locale.languageCode]?["listView"] ?? "List view";
  String get fullScreenView => _localizedValues[locale.languageCode]?["fullScreenView"] ?? "Full screen view";
  String get feedViewType => _localizedValues[locale.languageCode]?["feedViewType"] ?? "Feed view";
  String get listViewDescription => _localizedValues[locale.languageCode]?["listViewDescription"] ?? "Scroll through recipe cards";
  String get fullScreenViewDescription => _localizedValues[locale.languageCode]?["fullScreenViewDescription"] ?? "Immersive full-screen mode";

  // Empty States (user-visible messages)
  String get noMoreItems => _localizedValues[locale.languageCode]?["noMoreItems"] ?? "No more items";
  String get noSavedRecipes => _localizedValues[locale.languageCode]?["noSavedRecipes"] ?? "No saved recipes";
  String get startBookmarkingRecipes => _localizedValues[locale.languageCode]?["startBookmarkingRecipes"] ?? "Start bookmarking recipes to save them here";
  String get noStatisticsAvailable => _localizedValues[locale.languageCode]?["noStatisticsAvailable"] ?? "No statistics available";
  String get noRecipesFound => _localizedValues[locale.languageCode]?["noRecipesFound"] ?? "No recipes found";
  String get tryDifferentSearch => _localizedValues[locale.languageCode]?["tryDifferentSearch"] ?? "Try a different search term";
  String searchShowingResultsFor(String query) => _localizedValues[locale.languageCode]?["searchShowingResultsFor"]?.replaceAll("{query}", query) ?? "Showing results for “$query”";
  String get searchNoExactMatches => _localizedValues[locale.languageCode]?["searchNoExactMatches"] ?? "No exact matches — showing similar recipes";
  String get noUsersFound => _localizedValues[locale.languageCode]?["noUsersFound"] ?? "No users found";
  String get noResultsFound => _localizedValues[locale.languageCode]?["noResultsFound"] ?? "No results found";
  String get noRecentSearches => _localizedValues[locale.languageCode]?["noRecentSearches"] ?? "No recent searches";
  String get searchHistoryWillAppear => _localizedValues[locale.languageCode]?["searchHistoryWillAppear"] ?? "Your search history will appear here";
  String get recentSearches => _localizedValues[locale.languageCode]?["recentSearches"] ?? "Recent searches";
  String get users => _localizedValues[locale.languageCode]?["users"] ?? "Users";
  String get recipes => _localizedValues[locale.languageCode]?["recipes"] ?? "Recipes";
  String get seeAll => _localizedValues[locale.languageCode]?["seeAll"] ?? "See all";
  String get errorLoadingStatistics => _localizedValues[locale.languageCode]?["errorLoadingStatistics"] ?? "Error loading statistics";
  String get noEventDataAvailable => _localizedValues[locale.languageCode]?["noEventDataAvailable"] ?? "No event data available";
  String get noRecipeDataAvailable => _localizedValues[locale.languageCode]?["noRecipeDataAvailable"] ?? "No recipe data available";
  String get noDailyEventDataAvailable => _localizedValues[locale.languageCode]?["noDailyEventDataAvailable"] ?? "No daily event data available";
  String get noEventsRecorded => _localizedValues[locale.languageCode]?["noEventsRecorded"] ?? "No events recorded";
  String get noEventsAvailable => _localizedValues[locale.languageCode]?["noEventsAvailable"] ?? "No events available";
  String get trySelectingDifferentFilter => _localizedValues[locale.languageCode]?["trySelectingDifferentFilter"] ?? "Try selecting a different filter";
  String get errorLoadingEvents => _localizedValues[locale.languageCode]?["errorLoadingEvents"] ?? "Error loading events";
  String get today => _localizedValues[locale.languageCode]?["today"] ?? "Today";
  String get yesterday => _localizedValues[locale.languageCode]?["yesterday"] ?? "Yesterday";
  String get error => _localizedValues[locale.languageCode]?["error"] ?? "Error";
  String get dismiss => _localizedValues[locale.languageCode]?["dismiss"] ?? "Dismiss";
  String get skip => _localizedValues[locale.languageCode]?["skip"] ?? "Skip";
  String get tapToAdd => _localizedValues[locale.languageCode]?["tapToAdd"] ?? "Tap to add";
  String get commentPostedSuccessfully => _localizedValues[locale.languageCode]?["commentPostedSuccessfully"] ?? "Comment posted successfully";
  String get unableToConnect => _localizedValues[locale.languageCode]?["unableToConnect"] ?? "Unable to connect to the server. Please check your internet connection and try again.";
  String get requestTimedOut => _localizedValues[locale.languageCode]?["requestTimedOut"] ?? "Request timed out. Please try again.";
  String get connectionInterrupted => _localizedValues[locale.languageCode]?["connectionInterrupted"] ?? "Connection was interrupted. Please try again.";
  String get uploadCancelled => _localizedValues[locale.languageCode]?["uploadCancelled"] ?? "Upload was cancelled. Please try again.";
  String get needToLogIn => _localizedValues[locale.languageCode]?["needToLogIn"] ?? "You need to log in to perform this action.";
  String get noPermission => _localizedValues[locale.languageCode]?["noPermission"] ?? "You don't have permission to perform this action.";
  String get itemNotFound => _localizedValues[locale.languageCode]?["itemNotFound"] ?? "The requested item could not be found.";
  String get invalidInput => _localizedValues[locale.languageCode]?["invalidInput"] ?? "Invalid input. Please check your data and try again.";
  String get invalidRequest => _localizedValues[locale.languageCode]?["invalidRequest"] ?? "Invalid request. Please check your input and try again.";
  String get actionConflict => _localizedValues[locale.languageCode]?["actionConflict"] ?? "This action conflicts with the current state. Please refresh and try again.";
  String get fileTooLarge => _localizedValues[locale.languageCode]?["fileTooLarge"] ?? "The file is too large. Please use a smaller file.";
  String get invalidData => _localizedValues[locale.languageCode]?["invalidData"] ?? "Invalid data provided. Please check your input.";
  String get tooManyRequests => _localizedValues[locale.languageCode]?["tooManyRequests"] ?? "Too many requests. Please wait a moment and try again.";
  String get serverError => _localizedValues[locale.languageCode]?["serverError"] ?? "Server error. Please try again later.";
  String get errorOccurred => _localizedValues[locale.languageCode]?["errorOccurred"] ?? "An error occurred. Please try again.";
  String get minTimeCannotBeGreater => _localizedValues[locale.languageCode]?["minTimeCannotBeGreater"] ?? "Minimum time cannot be greater than maximum time";
  String get minCookingTimeCannotBeGreater => _localizedValues[locale.languageCode]?["minCookingTimeCannotBeGreater"] ?? "Minimum cooking time cannot be greater than maximum time";
  String get minCookingTimeMustBeValidNumber => _localizedValues[locale.languageCode]?["minCookingTimeMustBeValidNumber"] ?? "Minimum cooking time must be a valid number";
  String get maxCookingTimeMustBeValidNumber => _localizedValues[locale.languageCode]?["maxCookingTimeMustBeValidNumber"] ?? "Maximum cooking time must be a valid number";
  String get pleaseAddAtLeastOneIngredient => _localizedValues[locale.languageCode]?["pleaseAddAtLeastOneIngredient"] ?? "Please add at least one ingredient";
  String get pleaseAddAtLeastOneStep => _localizedValues[locale.languageCode]?["pleaseAddAtLeastOneStep"] ?? "Please add at least one step";
  String ingredientNameRequired(int index) => _localizedValues[locale.languageCode]?["ingredientNameRequired"]?.replaceAll("{index}", "${index + 1}") ?? "Ingredient ${index + 1}: name is required";
  String stepInstructionRequired(int index) => _localizedValues[locale.languageCode]?["stepInstructionRequired"]?.replaceAll("{index}", "${index + 1}") ?? "Step ${index + 1}: instruction is required";
  String get pleaseFillInRequiredFields => _localizedValues[locale.languageCode]?["pleaseFillInRequiredFields"] ?? "Please fix the following:";
  String get recipeTitleRequired => _localizedValues[locale.languageCode]?["recipeTitleRequired"] ?? "Recipe title is required";

  // Profile
  String get addAvatar => _localizedValues[locale.languageCode]?["addAvatar"] ?? "Add avatar";
  String get updateAvatar => _localizedValues[locale.languageCode]?["updateAvatar"] ?? "Update avatar";
  String get deleteAvatar => _localizedValues[locale.languageCode]?["deleteAvatar"] ?? "Delete avatar";
  String get areYouSureDeleteAvatar => _localizedValues[locale.languageCode]?["areYouSureDeleteAvatar"] ?? "Are you sure you want to remove your avatar?";
  String get followers => _localizedValues[locale.languageCode]?["followers"] ?? "Followers";
  String get followingTitle => _localizedValues[locale.languageCode]?["followingTitle"] ?? "Following";
  String get totalLikes => _localizedValues[locale.languageCode]?["totalLikes"] ?? "Total likes";
  String get private => _localizedValues[locale.languageCode]?["private"] ?? "Private";
  String get thisUsersFollowersListIsPrivate => _localizedValues[locale.languageCode]?["thisUsersFollowersListIsPrivate"] ?? "This user's followers list is private";
  String get noFollowers => _localizedValues[locale.languageCode]?["noFollowers"] ?? "No followers";
  String get thisUserDoesntHaveAnyFollowersYet => _localizedValues[locale.languageCode]?["thisUserDoesntHaveAnyFollowersYet"] ?? "This user doesn't have any followers yet";
  String get thisUsersFollowingListIsPrivate => _localizedValues[locale.languageCode]?["thisUsersFollowingListIsPrivate"] ?? "This user's following list is private";
  String get notFollowingAnyone => _localizedValues[locale.languageCode]?["notFollowingAnyone"] ?? "Not following anyone";
  String get thisUserIsntFollowingAnyoneYet => _localizedValues[locale.languageCode]?["thisUserIsntFollowingAnyoneYet"] ?? "This user isn't following anyone yet";
  String get privacy => _localizedValues[locale.languageCode]?["privacy"] ?? "Privacy";
  String get privateFollowers => _localizedValues[locale.languageCode]?["privateFollowers"] ?? "Private followers";
  String get privateFollowing => _localizedValues[locale.languageCode]?["privateFollowing"] ?? "Private following";
  String get hideYourFollowersListFromOthers => _localizedValues[locale.languageCode]?["hideYourFollowersListFromOthers"] ?? "Hide your followers list from others";
  String get hideYourFollowingListFromOthers => _localizedValues[locale.languageCode]?["hideYourFollowingListFromOthers"] ?? "Hide your following list from others";

  // Create Recipe Form
  String get title => _localizedValues[locale.languageCode]?["title"] ?? "Title";
  String get enterRecipeTitle => _localizedValues[locale.languageCode]?["enterRecipeTitle"] ?? "Enter recipe title";
  String get description => _localizedValues[locale.languageCode]?["description"] ?? "Description";
  String get describeYourRecipe => _localizedValues[locale.languageCode]?["describeYourRecipe"] ?? "Describe your recipe";
  String get cuisine => _localizedValues[locale.languageCode]?["cuisine"] ?? "Cuisine";
  String get cuisineExample => _localizedValues[locale.languageCode]?["cuisineExample"] ?? "e.g., Italian, Mexican, Asian";
  String get cuisineGeorgian => _localizedValues[locale.languageCode]?["cuisineGeorgian"] ?? "Georgian";
  String get cuisineItalian => _localizedValues[locale.languageCode]?["cuisineItalian"] ?? "Italian";
  String get cuisineMexican => _localizedValues[locale.languageCode]?["cuisineMexican"] ?? "Mexican";
  String get cuisineChinese => _localizedValues[locale.languageCode]?["cuisineChinese"] ?? "Chinese";
  String get cuisineJapanese => _localizedValues[locale.languageCode]?["cuisineJapanese"] ?? "Japanese";
  String get cuisineIndian => _localizedValues[locale.languageCode]?["cuisineIndian"] ?? "Indian";
  String get cuisineThai => _localizedValues[locale.languageCode]?["cuisineThai"] ?? "Thai";
  String get cuisineFrench => _localizedValues[locale.languageCode]?["cuisineFrench"] ?? "French";
  String get cuisineMediterranean => _localizedValues[locale.languageCode]?["cuisineMediterranean"] ?? "Mediterranean";
  String get cuisineAmerican => _localizedValues[locale.languageCode]?["cuisineAmerican"] ?? "American";
  String get cuisineKorean => _localizedValues[locale.languageCode]?["cuisineKorean"] ?? "Korean";
  String get minTimeMinutes => _localizedValues[locale.languageCode]?["minTimeMinutes"] ?? "Min time (minutes)";
  String get maxTimeMinutes => _localizedValues[locale.languageCode]?["maxTimeMinutes"] ?? "Max time (minutes)";
  String get prepTime => _localizedValues[locale.languageCode]?["prepTime"] ?? "Prep time";
  String get difficulty => _localizedValues[locale.languageCode]?["difficulty"] ?? "Difficulty";
  String get easy => _localizedValues[locale.languageCode]?["easy"] ?? "Easy";
  String get medium => _localizedValues[locale.languageCode]?["medium"] ?? "Medium";
  String get hard => _localizedValues[locale.languageCode]?["hard"] ?? "Hard";
  String get addTag => _localizedValues[locale.languageCode]?["addTag"] ?? "Add a tag";
  String get tags => _localizedValues[locale.languageCode]?["tags"] ?? "Tags";
  String get ingredients => _localizedValues[locale.languageCode]?["ingredients"] ?? "Ingredients";
  String get ingredientUnit => _localizedValues[locale.languageCode]?["ingredientUnit"] ?? "items";
  String get items => _localizedValues[locale.languageCode]?["items"] ?? "items";
  String get cookingTimeMinutes => _localizedValues[locale.languageCode]?["cookingTimeMinutes"] ?? "Cooking time (minutes)";
  String get minuteAbbreviation => _localizedValues[locale.languageCode]?["minuteAbbreviation"] ?? "min";
  String get servingSize => _localizedValues[locale.languageCode]?["servingSize"] ?? "Servings";
  String get perServing => _localizedValues[locale.languageCode]?["perServing"] ?? "per serving";
  String get wholeDish => _localizedValues[locale.languageCode]?["wholeDish"] ?? "whole dish";

  // Collections
  String get collections => _localizedValues[locale.languageCode]?["collections"] ?? "Collections";
  String get allSaved => _localizedValues[locale.languageCode]?["allSaved"] ?? "All";
  String nSaved(int count) => (_localizedValues[locale.languageCode]?["nSaved"] ?? "{count} saved").replaceAll("{count}", count.toString());
  String get searchSavedRecipes => _localizedValues[locale.languageCode]?["searchSavedRecipes"] ?? "Search saved recipes";
  String get searchCollections => _localizedValues[locale.languageCode]?["searchCollections"] ?? "Search collections";
  String get noMatches => _localizedValues[locale.languageCode]?["noMatches"] ?? "No matches";
  String nothingMatches(String query) => (_localizedValues[locale.languageCode]?["nothingMatches"] ?? 'Nothing matches "{query}"').replaceAll("{query}", query);
  String get sortMostLiked => _localizedValues[locale.languageCode]?["sortMostLiked"] ?? "Most liked";
  String get sortAZ => _localizedValues[locale.languageCode]?["sortAZ"] ?? "A–Z";
  String get createCollection => _localizedValues[locale.languageCode]?["createCollection"] ?? "Create collection";
  String get collectionName => _localizedValues[locale.languageCode]?["collectionName"] ?? "Collection name";
  String get enterCollectionName => _localizedValues[locale.languageCode]?["enterCollectionName"] ?? "Enter collection name";
  String get renameCollection => _localizedValues[locale.languageCode]?["renameCollection"] ?? "Rename collection";
  String get deleteCollection => _localizedValues[locale.languageCode]?["deleteCollection"] ?? "Delete collection";
  String get deleteCollectionConfirm => _localizedValues[locale.languageCode]?["deleteCollectionConfirm"] ?? "Are you sure you want to delete this collection? Recipes will become regular bookmarks.";
  String get collectionCreated => _localizedValues[locale.languageCode]?["collectionCreated"] ?? "Collection created";
  String get collectionRenamed => _localizedValues[locale.languageCode]?["collectionRenamed"] ?? "Collection renamed";
  String get collectionDeleted => _localizedValues[locale.languageCode]?["collectionDeleted"] ?? "Collection deleted";
  String get addToCollection => _localizedValues[locale.languageCode]?["addToCollection"] ?? "Add to collection";
  String get recipeAddedToCollection => _localizedValues[locale.languageCode]?["recipeAddedToCollection"] ?? "Added to collection";
  String get recipeRemovedFromCollection => _localizedValues[locale.languageCode]?["recipeRemovedFromCollection"] ?? "Removed from collection";
  String get noCollections => _localizedValues[locale.languageCode]?["noCollections"] ?? "No collections yet";
  String get createFirstCollection => _localizedValues[locale.languageCode]?["createFirstCollection"] ?? "Create your first collection to organize your saved recipes";
  String get emptyCollection => _localizedValues[locale.languageCode]?["emptyCollection"] ?? "No recipes in this collection";
  String get addRecipesToCollection => _localizedValues[locale.languageCode]?["addRecipesToCollection"] ?? "To add a recipe, press and hold its bookmark icon, then choose this collection";
  String nRecipes(int count) => count == 1
      ? (_localizedValues[locale.languageCode]?["nRecipesSingular"]?.replaceAll("{count}", count.toString()) ?? "$count recipe")
      : (_localizedValues[locale.languageCode]?["nRecipesPlural"]?.replaceAll("{count}", count.toString()) ?? "$count recipes");
  String nServings(int count) => count == 1
      ? (_localizedValues[locale.languageCode]?["nServingsSingular"]?.replaceAll("{count}", count.toString()) ?? "$count serving")
      : (_localizedValues[locale.languageCode]?["nServingsPlural"]?.replaceAll("{count}", count.toString()) ?? "$count servings");
  String get createNew => _localizedValues[locale.languageCode]?["createNew"] ?? "Create new";
  String get create => _localizedValues[locale.languageCode]?["create"] ?? "Create";
  String get removeFromCollection => _localizedValues[locale.languageCode]?["removeFromCollection"] ?? "Remove from collection";
  String removeRecipeFromCollectionConfirm(String title) =>
      _localizedValues[locale.languageCode]?["removeRecipeFromCollectionConfirm"]?.replaceAll("{title}", title) ?? "Remove \"$title\" from this collection? This will fully unbookmark the recipe.";
  String get removeBookmark => _localizedValues[locale.languageCode]?["removeBookmark"] ?? "Remove bookmark";
  String removeBookmarkConfirm(String title) =>
      _localizedValues[locale.languageCode]?["removeBookmarkConfirm"]?.replaceAll("{title}", title) ?? "Remove \"$title\" from saved recipes?";
  String get bookmarkRemoved => _localizedValues[locale.languageCode]?["bookmarkRemoved"] ?? "Removed from saved recipes";
  String get movedToCollection => _localizedValues[locale.languageCode]?["movedToCollection"] ?? "Moved to collection";
  String get regularBookmarks => _localizedValues[locale.languageCode]?["regularBookmarks"] ?? "Regular bookmarks";
  String get movedToBookmarks => _localizedValues[locale.languageCode]?["movedToBookmarks"] ?? "Moved to bookmarks";
  String get recipeAlreadyInCollection => _localizedValues[locale.languageCode]?["recipeAlreadyInCollection"] ?? "Recipe is already in a collection. It will be moved.";

  // Multi-select
  String nSelected(int count) => _localizedValues[locale.languageCode]?["nSelected"]?.replaceAll("{count}", count.toString()) ?? "$count selected";
  String get moveToCollection => _localizedValues[locale.languageCode]?["moveToCollection"] ?? "Move to collection";
  String get removeBookmarks => _localizedValues[locale.languageCode]?["removeBookmarks"] ?? "Remove bookmarks";
  String removeSelectedBookmarksConfirm(int count) => _localizedValues[locale.languageCode]?["removeSelectedBookmarksConfirm"]?.replaceAll("{count}", count.toString()) ?? "Remove $count recipes from saved?";
  String bulkMoveSuccess(int count) => _localizedValues[locale.languageCode]?["bulkMoveSuccess"]?.replaceAll("{count}", count.toString()) ?? "Moved $count recipes";
  String bulkRemoveSuccess(int count) => _localizedValues[locale.languageCode]?["bulkRemoveSuccess"]?.replaceAll("{count}", count.toString()) ?? "Removed $count recipes";
  String get selectAll => _localizedValues[locale.languageCode]?["selectAll"] ?? "Select all";

  String get min => _localizedValues[locale.languageCode]?["min"] ?? "Min";
  String get max => _localizedValues[locale.languageCode]?["max"] ?? "Max";
  String get quantity => _localizedValues[locale.languageCode]?["quantity"] ?? "Quantity";
  String get quantityExample => _localizedValues[locale.languageCode]?["quantityExample"] ?? "e.g., 2";
  String get unit => _localizedValues[locale.languageCode]?["unit"] ?? "Unit";
  String get unitExample => _localizedValues[locale.languageCode]?["unitExample"] ?? "e.g., cups";
  String get cupsHint => _localizedValues[locale.languageCode]?["cupsHint"] ?? "cups";
  String get ingredient => _localizedValues[locale.languageCode]?["ingredient"] ?? "Ingredient";
  String get ingredientExample => _localizedValues[locale.languageCode]?["ingredientExample"] ?? "e.g., flour";
  String get instruction => _localizedValues[locale.languageCode]?["instruction"] ?? "Instruction";
  String get images => _localizedValues[locale.languageCode]?["images"] ?? "Images";
  String get processingImage => _localizedValues[locale.languageCode]?["processingImage"] ?? "Processing image...";
  String get cropImage => _localizedValues[locale.languageCode]?["cropImage"] ?? "Crop image";
  String get moveAndResize => _localizedValues[locale.languageCode]?["moveAndResize"] ?? "Move and resize";
  String imageTooLarge(String sizeMB, String maxMB) =>
      (_localizedValues[locale.languageCode]?["imageTooLarge"] ?? "Image is too large ({sizeMB}MB). Maximum size is {maxMB}MB. Please choose a smaller image.")
          .replaceAll("{sizeMB}", sizeMB)
          .replaceAll("{maxMB}", maxMB);
  String imageCompressionFailed(String maxMB) =>
      (_localizedValues[locale.languageCode]?["imageCompressionFailed"] ?? "Could not process image. Please choose an image smaller than {maxMB}MB.")
          .replaceAll("{maxMB}", maxMB);
  String get describeThisStep => _localizedValues[locale.languageCode]?["describeThisStep"] ?? "Describe this step";
  String get createRecipeTitle => _localizedValues[locale.languageCode]?["createRecipeTitle"] ?? "Create recipe";
  String get editRecipe => _localizedValues[locale.languageCode]?["editRecipe"] ?? "Edit recipe";

  // Search
  String get switchToUsers => _localizedValues[locale.languageCode]?["switchToUsers"] ?? "Switch to users";
  String get switchToRecipes => _localizedValues[locale.languageCode]?["switchToRecipes"] ?? "Switch to recipes";
  String get filters => _localizedValues[locale.languageCode]?["filters"] ?? "Filters";
  String get searchUsers => _localizedValues[locale.languageCode]?["searchUsers"] ?? "Search users...";

  // Pantry Search (Cook with What I Have)
  String get enterIngredient => _localizedValues[locale.languageCode]?["enterIngredient"] ?? "e.g. onion, tomato";
  String get matchThreshold => _localizedValues[locale.languageCode]?["matchThreshold"] ?? "Match threshold:";
  String get missing => _localizedValues[locale.languageCode]?["missing"] ?? "Missing";

  // Analytics
  String get statistics => _localizedValues[locale.languageCode]?["statistics"] ?? "Statistics";
  String get events => _localizedValues[locale.languageCode]?["events"] ?? "Events";
  String get overallStatistics => _localizedValues[locale.languageCode]?["overallStatistics"] ?? "Overall statistics";
  String get eventsByType => _localizedValues[locale.languageCode]?["eventsByType"] ?? "Events by type";
  String get topRecipesLast30Days => _localizedValues[locale.languageCode]?["topRecipesLast30Days"] ?? "Top recipes (last 30 days)";
  String get dailyEventsLast30Days => _localizedValues[locale.languageCode]?["dailyEventsLast30Days"] ?? "Daily events (last 30 days)";
  String get totalEvents => _localizedValues[locale.languageCode]?["totalEvents"] ?? "Total events";
  String get uniqueUsers => _localizedValues[locale.languageCode]?["uniqueUsers"] ?? "Unique users";
  String get uniqueRecipes => _localizedValues[locale.languageCode]?["uniqueRecipes"] ?? "Unique recipes";
  String get last24Hours => _localizedValues[locale.languageCode]?["last24Hours"] ?? "Last 24 hours";
  String get last7DaysStat => _localizedValues[locale.languageCode]?["last7DaysStat"] ?? "Last 7 days";
  String get last30DaysStat => _localizedValues[locale.languageCode]?["last30DaysStat"] ?? "Last 30 days";
  String get total => _localizedValues[locale.languageCode]?["total"] ?? "Total";
  String get eventTimeline => _localizedValues[locale.languageCode]?["eventTimeline"] ?? "Event timeline";
  String get views => _localizedValues[locale.languageCode]?["views"] ?? "Views";
  String get likes => _localizedValues[locale.languageCode]?["likes"] ?? "Likes";
  String get bookmarks => _localizedValues[locale.languageCode]?["bookmarks"] ?? "Bookmarks";
  String get comments => _localizedValues[locale.languageCode]?["comments"] ?? "Comments";
  String get searches => _localizedValues[locale.languageCode]?["searches"] ?? "Searches";
  String get all => _localizedValues[locale.languageCode]?["all"] ?? "All";
  String get user => _localizedValues[locale.languageCode]?["user"] ?? "User";
  String get recipe => _localizedValues[locale.languageCode]?["recipe"] ?? "Recipe";
  String get eventsText => _localizedValues[locale.languageCode]?["eventsText"] ?? "events";

  // Recipe Detail
  String get deleteRecipe => _localizedValues[locale.languageCode]?["deleteRecipe"] ?? "Delete recipe";
  String get areYouSureDeleteRecipe => _localizedValues[locale.languageCode]?["areYouSureDeleteRecipe"] ?? "Are you sure you want to delete";
  String get thisActionCannotBeUndone => _localizedValues[locale.languageCode]?["thisActionCannotBeUndone"] ?? "This action cannot be undone.";
  String get recipeDeletedSuccessfully => _localizedValues[locale.languageCode]?["recipeDeletedSuccessfully"] ?? "Recipe deleted successfully";
  String get recipeCreatedSuccessfully => _localizedValues[locale.languageCode]?["recipeCreatedSuccessfully"] ?? "Recipe created successfully";
  String get recipeUpdatedSuccessfully => _localizedValues[locale.languageCode]?["recipeUpdatedSuccessfully"] ?? "Recipe updated successfully";
  String get likedBy => _localizedValues[locale.languageCode]?["likedBy"] ?? "Liked by";
  String get noLikesYet => _localizedValues[locale.languageCode]?["noLikesYet"] ?? "No likes yet";
  String get notFound => _localizedValues[locale.languageCode]?["notFound"] ?? "Not found";
  String get somethingWentWrong => _localizedValues[locale.languageCode]?["somethingWentWrong"] ?? "Something went wrong";
  String get steps => _localizedValues[locale.languageCode]?["steps"] ?? "Steps";
  String get noStepsYet => _localizedValues[locale.languageCode]?["noStepsYet"] ?? "No steps yet. Add one to get started!";
  String get noIngredientsYet => _localizedValues[locale.languageCode]?["noIngredientsYet"] ?? "No ingredients yet. Add your first ingredient!";
  String get addCoverPhoto => _localizedValues[locale.languageCode]?["addCoverPhoto"] ?? "Add cover photo";
  String get changeCoverPhoto => _localizedValues[locale.languageCode]?["changeCoverPhoto"] ?? "Change cover photo";
  String get removeCoverPhoto => _localizedValues[locale.languageCode]?["removeCoverPhoto"] ?? "Remove cover photo";
  String get selectCoverPhotoTitle => _localizedValues[locale.languageCode]?["selectCoverPhotoTitle"] ?? "Select cover photo";
  String get coverPhotoUpdated => _localizedValues[locale.languageCode]?["coverPhotoUpdated"] ?? "Cover photo updated";
  String get coverPhotoRemoved => _localizedValues[locale.languageCode]?["coverPhotoRemoved"] ?? "Cover photo removed";
  String get noRecipesForCover => _localizedValues[locale.languageCode]?["noRecipesForCover"] ?? "Upload a recipe with a photo first";
  String get tapToUpload => _localizedValues[locale.languageCode]?["tapToUpload"] ?? "Tap to upload";
  String get basicInfo => _localizedValues[locale.languageCode]?["basicInfo"] ?? "Basic info";
  String get cookingDetails => _localizedValues[locale.languageCode]?["cookingDetails"] ?? "Cooking details";
  String get saveChanges => _localizedValues[locale.languageCode]?["saveChanges"] ?? "Save changes";
  String get publishRecipe => _localizedValues[locale.languageCode]?["publishRecipe"] ?? "Publish recipe";

  // Language
  String get english => _localizedValues[locale.languageCode]?["english"] ?? "English";
  String get georgian => _localizedValues[locale.languageCode]?["georgian"] ?? "Georgian";
  String get language => _localizedValues[locale.languageCode]?["language"] ?? "Language";
  String get changeAppLanguage => _localizedValues[locale.languageCode]?["changeAppLanguage"] ?? "Change app language";

  // Settings
  String get settings => _localizedValues[locale.languageCode]?["settings"] ?? "Settings";
  String get appPreferences => _localizedValues[locale.languageCode]?["appPreferences"] ?? "App preferences";
  String get feedPreferences => _localizedValues[locale.languageCode]?["feedPreferences"] ?? "Feed preferences";
  String get quickAccess => _localizedValues[locale.languageCode]?["quickAccess"] ?? "Quick access";
  String get library => _localizedValues[locale.languageCode]?["library"] ?? "Library";
  String get signOut => _localizedValues[locale.languageCode]?["signOut"] ?? "Sign out";
  String get signOutConfirmTitle => _localizedValues[locale.languageCode]?["signOutConfirmTitle"] ?? "Sign out?";
  String get signOutConfirmMessage => _localizedValues[locale.languageCode]?["signOutConfirmMessage"] ?? "Are you sure you want to sign out?";
  String get appearance => _localizedValues[locale.languageCode]?["appearance"] ?? "Appearance";
  String get themeMode => _localizedValues[locale.languageCode]?["themeMode"] ?? "Theme mode";
  String get system => _localizedValues[locale.languageCode]?["system"] ?? "System";
  String get light => _localizedValues[locale.languageCode]?["light"] ?? "Light";
  String get dark => _localizedValues[locale.languageCode]?["dark"] ?? "Dark";
  String get account => _localizedValues[locale.languageCode]?["account"] ?? "Account";
  String get about => _localizedValues[locale.languageCode]?["about"] ?? "About";
  String get version => _localizedValues[locale.languageCode]?["version"] ?? "Version";
  String get followSystemTheme => _localizedValues[locale.languageCode]?["followSystemTheme"] ?? "Follow system theme";
  String get lightTheme => _localizedValues[locale.languageCode]?["lightTheme"] ?? "Light theme";
  String get darkTheme => _localizedValues[locale.languageCode]?["darkTheme"] ?? "Dark theme";
  String get englishLanguage => _localizedValues[locale.languageCode]?["englishLanguage"] ?? "English";
  String get georgianLanguage => _localizedValues[locale.languageCode]?["georgianLanguage"] ?? "ქართული";
  String get helpAndSupport => _localizedValues[locale.languageCode]?["helpAndSupport"] ?? "Help & support";
  String get termsAndPrivacy => _localizedValues[locale.languageCode]?["termsAndPrivacy"] ?? "Terms & Privacy";

  // Profile Edit
  String get editProfile => _localizedValues[locale.languageCode]?["editProfile"] ?? "Edit profile";
  String get profileUpdateInfo => _localizedValues[locale.languageCode]?["profileUpdateInfo"] ?? "Update your profile information. Changes will be visible to other users.";
  String get enterDisplayName => _localizedValues[locale.languageCode]?["enterDisplayName"] ?? "Enter display name";
  String get displayNameTooLong => _localizedValues[locale.languageCode]?["displayNameTooLong"] ?? "Display name must be at most 100 characters";
  String get bio => _localizedValues[locale.languageCode]?["bio"] ?? "Bio";
  String get enterBio => _localizedValues[locale.languageCode]?["enterBio"] ?? "Tell us about yourself";
  String get bioTooLong => _localizedValues[locale.languageCode]?["bioTooLong"] ?? "Bio must be at most 500 characters";
  String get saving => _localizedValues[locale.languageCode]?["saving"] ?? "Saving...";
  String get discardChanges => _localizedValues[locale.languageCode]?["discardChanges"] ?? "Discard changes?";
  String get unsavedChangesMessage => _localizedValues[locale.languageCode]?["unsavedChangesMessage"] ?? "You have unsaved changes. Are you sure you want to discard them?";
  String get discard => _localizedValues[locale.languageCode]?["discard"] ?? "Discard";

  // Help & Support
  String get helpWelcomeTitle => _localizedValues[locale.languageCode]?["helpWelcomeTitle"] ?? "Welcome to Help & support";
  String get helpWelcomeMessage => _localizedValues[locale.languageCode]?["helpWelcomeMessage"] ?? "I'm a solo developer working on Yummy. While I don't have a dedicated support team, I'm here to help! Please check the FAQs below first, and if you still need assistance, feel free to reach out.";
  String get faq => _localizedValues[locale.languageCode]?["faq"] ?? "Frequently asked questions";
  String get faqHowToCreateRecipe => _localizedValues[locale.languageCode]?["faqHowToCreateRecipe"] ?? "How do I create a recipe?";
  String get faqHowToCreateRecipeAnswer => _localizedValues[locale.languageCode]?["faqHowToCreateRecipeAnswer"] ?? "Tap the '+' button in the navigation bar. Fill in the recipe details including title, description, ingredients, steps, and images, then save.";
  String get faqHowToSaveRecipe => _localizedValues[locale.languageCode]?["faqHowToSaveRecipe"] ?? "How do I save a recipe?";
  String get faqHowToSaveRecipeAnswer => _localizedValues[locale.languageCode]?["faqHowToSaveRecipeAnswer"] ?? "Tap the bookmark icon on a recipe. Your saved recipes are on your profile, under 'Saved recipes'. To put a recipe in a collection, press and hold the bookmark icon.";
  String get faqHowToSearch => _localizedValues[locale.languageCode]?["faqHowToSearch"] ?? "How do I search for recipes?";
  String get faqHowToSearchAnswer => _localizedValues[locale.languageCode]?["faqHowToSearchAnswer"] ?? "Use the search icon in the navigation bar. You can search by recipe name, ingredients, or cuisine type. Use filters to narrow down your search results.";
  String get faqPantry => _localizedValues[locale.languageCode]?["faqPantry"] ?? "How do I find recipes for what I have at home?";
  String get faqPantryAnswer => _localizedValues[locale.languageCode]?["faqPantryAnswer"] ?? "Open Search and choose 'By ingredients'. Enter what you have and you'll see the recipes that match best. The percentage is how much of a recipe you already have: 50% means 3 of 6 ingredients. What's missing is in red. Salt, water and oil don't count.";
  String get faqCookingMode => _localizedValues[locale.languageCode]?["faqCookingMode"] ?? "How do I cook a recipe step by step?";
  String get faqCookingModeAnswer => _localizedValues[locale.languageCode]?["faqCookingModeAnswer"] ?? "Tap 'Start cooking' on a recipe. You'll see one step at a time and the screen stays on. On some Android phones you can also wave your hand over the top of the phone to go to the next step. Tap the hand icon to turn that on or off.";
  String get faqCalories => _localizedValues[locale.languageCode]?["faqCalories"] ?? "Are the calories for the whole dish or one serving?";
  String get faqCaloriesAnswer => _localizedValues[locale.languageCode]?["faqCaloriesAnswer"] ?? "If the recipe says how many servings it makes, the calories are for one serving. If not, they are for the whole dish. The label next to the number tells you which. Calories are an estimate based on the ingredients and their amounts.";
  String get faqShoppingList => _localizedValues[locale.languageCode]?["faqShoppingList"] ?? "How does the shopping list work?";
  String get faqShoppingListAnswer => _localizedValues[locale.languageCode]?["faqShoppingListAnswer"] ?? "On a recipe, tick what you already have, then tap 'Add to shopping list' above the ingredients. Only the rest is added. Your list is on your profile, and you can also add things to it yourself under 'Manual'.";
  String get faqHowToFollowUser => _localizedValues[locale.languageCode]?["faqHowToFollowUser"] ?? "How do I follow other users?";
  String get faqHowToFollowUserAnswer => _localizedValues[locale.languageCode]?["faqHowToFollowUserAnswer"] ?? "Visit a user's profile and tap the 'Follow' button. You'll see their recipes in your 'Following' feed.";
  String get faqAccountIssues => _localizedValues[locale.languageCode]?["faqAccountIssues"] ?? "I'm having trouble with my account. What should I do?";
  String get faqAccountIssuesAnswer => _localizedValues[locale.languageCode]?["faqAccountIssuesAnswer"] ?? "Try logging out and logging back in. If you've forgotten your password, use the password reset option on the login screen. If issues persist, contact us using the information below.";
  String get faqAppNotWorking => _localizedValues[locale.languageCode]?["faqAppNotWorking"] ?? "The app isn't working properly. What can I do?";
  String get faqAppNotWorkingAnswer => _localizedValues[locale.languageCode]?["faqAppNotWorkingAnswer"] ?? "First, try closing and reopening the app. If that doesn't help, try restarting your device. Make sure you have a stable internet connection. If the problem continues, please report it using the bug reporting section below.";
  String get reportIssues => _localizedValues[locale.languageCode]?["reportIssues"] ?? "Report issues & bugs";
  String get reportIssuesInstructions => _localizedValues[locale.languageCode]?["reportIssuesInstructions"] ?? "When reporting a bug or issue, please include:";
  String get reportIssuesAppVersion => _localizedValues[locale.languageCode]?["reportIssuesAppVersion"] ?? "App version (shown below)";
  String get reportIssuesDeviceInfo => _localizedValues[locale.languageCode]?["reportIssuesDeviceInfo"] ?? "Your device type and OS version";
  String get reportIssuesStepsToReproduce => _localizedValues[locale.languageCode]?["reportIssuesStepsToReproduce"] ?? "Steps to reproduce the issue";
  String get reportIssuesScreenshots => _localizedValues[locale.languageCode]?["reportIssuesScreenshots"] ?? "Screenshots if possible";
  String get reportIssuesExpectedBehavior => _localizedValues[locale.languageCode]?["reportIssuesExpectedBehavior"] ?? "What you expected to happen";
  String get reportIssuesNote => _localizedValues[locale.languageCode]?["reportIssuesNote"] ?? "Note: As a solo developer, I may not be able to respond immediately, but I review all reports and work on fixes in order of priority.";
  String get contactUs => _localizedValues[locale.languageCode]?["contactUs"] ?? "Contact us";
  String get contactEmail => _localizedValues[locale.languageCode]?["contactEmail"] ?? "Email support";
  String get copyEmailAddress => _localizedValues[locale.languageCode]?["copyEmailAddress"] ?? "Copy email address";
  String get copyEmailAddressSubtitle => _localizedValues[locale.languageCode]?["copyEmailAddressSubtitle"] ?? "Copy the support email to your clipboard";
  String get emailCopiedToClipboard => _localizedValues[locale.languageCode]?["emailCopiedToClipboard"] ?? "Email address copied to clipboard";
  String get appInformation => _localizedValues[locale.languageCode]?["appInformation"] ?? "App information";
  String get appDescription => _localizedValues[locale.languageCode]?["appDescription"] ?? "Your personal recipe collection and sharing platform";
  String get versionCopiedToClipboard => _localizedValues[locale.languageCode]?["versionCopiedToClipboard"] ?? "Version copied to clipboard";
  String get termsOfService => _localizedValues[locale.languageCode]?["termsOfService"] ?? "Terms of Service";
  String get privacyPolicy => _localizedValues[locale.languageCode]?["privacyPolicy"] ?? "Privacy Policy";
  
  // Terms of Service sections
  String get termsAcceptanceTitle => _localizedValues[locale.languageCode]?["termsAcceptanceTitle"] ?? "1. Acceptance of Terms";
  String get termsAcceptanceContent => _localizedValues[locale.languageCode]?["termsAcceptanceContent"] ?? "By accessing and using Yummy, you accept and agree to be bound by the terms and provision of this agreement.";
  String get termsLicenseTitle => _localizedValues[locale.languageCode]?["termsLicenseTitle"] ?? "2. Use license";
  String get termsLicenseContent => _localizedValues[locale.languageCode]?["termsLicenseContent"] ?? "Permission is granted to temporarily use Yummy for personal, non-commercial purposes. This license does not include:\n\n• Reselling or sublicensing the service\n• Using the service for any commercial purpose\n• Removing any copyright or proprietary notations";
  String get termsAccountsTitle => _localizedValues[locale.languageCode]?["termsAccountsTitle"] ?? "3. User accounts";
  String get termsAccountsContent => _localizedValues[locale.languageCode]?["termsAccountsContent"] ?? "You are responsible for maintaining the confidentiality of your account credentials. You agree to:\n\n• Provide accurate and complete information\n• Keep your password secure\n• Notify us immediately of any unauthorized use";
  String get termsContentTitle => _localizedValues[locale.languageCode]?["termsContentTitle"] ?? "4. User content";
  String get termsContentContent => _localizedValues[locale.languageCode]?["termsContentContent"] ?? "You retain ownership of content you post on Yummy. By posting content, you grant us a license to use, modify, and display your content on the platform.";
  String get termsProhibitedTitle => _localizedValues[locale.languageCode]?["termsProhibitedTitle"] ?? "5. Prohibited uses";
  String get termsProhibitedContent => _localizedValues[locale.languageCode]?["termsProhibitedContent"] ?? "You may not use Yummy to:\n\n• Violate any laws or regulations\n• Infringe on intellectual property rights\n• Post harmful, offensive, or illegal content\n• Spam or harass other users";
  String get termsObjectionableTitle => _localizedValues[locale.languageCode]?["termsObjectionableTitle"] ?? "6. Objectionable content & abusive users";
  String get termsObjectionableContent => _localizedValues[locale.languageCode]?["termsObjectionableContent"] ?? "Yummy has a zero-tolerance policy for objectionable content and abusive behavior.\n\nObjectionable content includes but is not limited to:\n• Content that is offensive, hateful, or discriminatory\n• Harassment, bullying, or threats directed at any user\n• Sexually explicit or violent material\n• Content that exploits or endangers minors\n• Misinformation or content designed to deceive\n\nAbusive behavior includes:\n• Harassing, threatening, or intimidating other users\n• Repeated unwanted contact after being asked to stop\n• Impersonating other users or public figures\n• Coordinated attacks on individuals or groups\n\nUsers who post objectionable content or engage in abusive behavior will have their content removed and their account suspended or permanently banned. We act on all credible reports promptly.";
  String get termsTerminationTitle => _localizedValues[locale.languageCode]?["termsTerminationTitle"] ?? "7. Termination";
  String get termsTerminationContent => _localizedValues[locale.languageCode]?["termsTerminationContent"] ?? "We reserve the right to terminate or suspend your account at any time for violations of these terms.";
  String get termsChangesTitle => _localizedValues[locale.languageCode]?["termsChangesTitle"] ?? "8. Changes to Terms";
  String get termsChangesContent => _localizedValues[locale.languageCode]?["termsChangesContent"] ?? "We reserve the right to modify these terms at any time. Continued use of the service after changes constitutes acceptance of the new terms.";
  
  // Privacy Policy sections
  String get privacyCollectTitle => _localizedValues[locale.languageCode]?["privacyCollectTitle"] ?? "1. Information we collect";
  String get privacyCollectContent => _localizedValues[locale.languageCode]?["privacyCollectContent"] ?? "We collect information that you provide directly to us, including:\n\n• Account information (username, email, display name)\n• Content you create (recipes, comments, images)\n• Usage data and analytics\n• Device information and identifiers";
  String get privacyUseTitle => _localizedValues[locale.languageCode]?["privacyUseTitle"] ?? "2. How we use your information";
  String get privacyUseContent => _localizedValues[locale.languageCode]?["privacyUseContent"] ?? "We use the information we collect to:\n\n• Provide and improve our services\n• Personalize your experience\n• Communicate with you about your account\n• Analyze usage patterns and trends\n• Ensure security and prevent fraud";
  String get privacySharingTitle => _localizedValues[locale.languageCode]?["privacySharingTitle"] ?? "3. Information sharing";
  String get privacySharingContent => _localizedValues[locale.languageCode]?["privacySharingContent"] ?? "We do not sell your personal information. We may share your information only:\n\n• With your consent\n• To comply with legal obligations\n• To protect our rights and safety\n• With service providers who assist us (under strict confidentiality agreements)";
  String get privacySecurityTitle => _localizedValues[locale.languageCode]?["privacySecurityTitle"] ?? "4. Data security";
  String get privacySecurityContent => _localizedValues[locale.languageCode]?["privacySecurityContent"] ?? "We implement appropriate technical and organizational measures to protect your personal information. However, no method of transmission over the internet is 100% secure.";
  String get privacyRightsTitle => _localizedValues[locale.languageCode]?["privacyRightsTitle"] ?? "5. Your rights";
  String get privacyRightsContent => _localizedValues[locale.languageCode]?["privacyRightsContent"] ?? "You have the right to:\n\n• Access your personal information\n• Correct inaccurate information\n• Delete your account and data\n• Opt-out of certain data processing\n• Export your data";
  String get privacyCookiesTitle => _localizedValues[locale.languageCode]?["privacyCookiesTitle"] ?? "6. Cookies and tracking";
  String get privacyCookiesContent => _localizedValues[locale.languageCode]?["privacyCookiesContent"] ?? "We use cookies and similar technologies to enhance your experience, analyze usage, and assist with marketing efforts. You can control cookies through your browser settings.";
  String get privacyChildrenTitle => _localizedValues[locale.languageCode]?["privacyChildrenTitle"] ?? "7. Children's Privacy";
  String get privacyChildrenContent => _localizedValues[locale.languageCode]?["privacyChildrenContent"] ?? "Yummy is not intended for users under the age of 13. We do not knowingly collect personal information from children under 13.";
  String get privacyChangesTitle => _localizedValues[locale.languageCode]?["privacyChangesTitle"] ?? "8. Changes to Privacy Policy";
  String get privacyChangesContent => _localizedValues[locale.languageCode]?["privacyChangesContent"] ?? "We may update this privacy policy from time to time. We will notify you of any material changes by posting the new policy on this page.";
  String get privacyContactTitle => _localizedValues[locale.languageCode]?["privacyContactTitle"] ?? "9. Contact us";
  String get privacyContactContent => _localizedValues[locale.languageCode]?["privacyContactContent"] ?? "If you have questions about this privacy policy, please contact us through the app settings or support channels.";
  String get acceptTermsText => _localizedValues[locale.languageCode]?["acceptTermsText"] ?? "I accept the ";
  String get acceptTermsFull => _localizedValues[locale.languageCode]?["acceptTermsFull"] ?? "I have read and accept the Terms & Privacy Policy";
  String get viewFullTerms => _localizedValues[locale.languageCode]?["viewFullTerms"] ?? "View full Terms & Privacy Policy";
  String get termsSummary => _localizedValues[locale.languageCode]?["termsSummary"] ?? "Key points: You are responsible for your account, you retain ownership of your content, and you agree not to use the service for prohibited purposes.";
  String get privacySummary => _localizedValues[locale.languageCode]?["privacySummary"] ?? "We collect information you provide, usage data, and device information. We use this to provide and improve our services, personalize your experience, and ensure security. We do not sell your personal information.";
  String get privacyRightsSummary => _localizedValues[locale.languageCode]?["privacyRightsSummary"] ?? "You have the right to access, correct, delete, and export your data. You can opt-out of certain data processing.";
  
  // Email Verification
  String get verifyEmail => _localizedValues[locale.languageCode]?["verifyEmail"] ?? "Verify email";
  String get verifyEmailTitle => _localizedValues[locale.languageCode]?["verifyEmailTitle"] ?? "Verify your email";
  String verifyEmailMessage(String email) => _localizedValues[locale.languageCode]?["verifyEmailMessage"]?.replaceAll("{email}", email) ?? "We've sent a verification code to $email. Please enter it below to verify your email address.";
  String get verificationCode => _localizedValues[locale.languageCode]?["verificationCode"] ?? "Verification code";
  String get enterVerificationCode => _localizedValues[locale.languageCode]?["enterVerificationCode"] ?? "Enter the code from your email";
  String get verify => _localizedValues[locale.languageCode]?["verify"] ?? "Verify";
  String get resendVerificationCode => _localizedValues[locale.languageCode]?["resendVerificationCode"] ?? "Resend code";
  String get verificationEmailSent => _localizedValues[locale.languageCode]?["verificationEmailSent"] ?? "Verification email sent!";
  String get pleaseEnterVerificationCode => _localizedValues[locale.languageCode]?["pleaseEnterVerificationCode"] ?? "Please enter the verification code";
  String get wrongEmailSignOut => _localizedValues[locale.languageCode]?["wrongEmailSignOut"] ?? "Wrong email? Sign out";
  String get wrongEmailSignOutConfirmTitle => _localizedValues[locale.languageCode]?["wrongEmailSignOutConfirmTitle"] ?? "Sign out?";
  String get wrongEmailSignOutConfirmMessage => _localizedValues[locale.languageCode]?["wrongEmailSignOutConfirmMessage"] ?? "You'll be signed out and can register again with the correct email.";
  String get yourEmail => _localizedValues[locale.languageCode]?["yourEmail"] ?? "your email";
  String verifyEmailSendPrompt(String email) => (_localizedValues[locale.languageCode]?["verifyEmailSendPrompt"] ?? "We'll send a 6-digit code to {email}.\nTap below when you're ready.").replaceAll("{email}", email);
  String get sendVerificationEmail => _localizedValues[locale.languageCode]?["sendVerificationEmail"] ?? "Send verification email";
  String get checkYourEmail => _localizedValues[locale.languageCode]?["checkYourEmail"] ?? "Check your email";
  String verifyEmailCodeSent(String email) => (_localizedValues[locale.languageCode]?["verifyEmailCodeSent"] ?? "We sent a 6-digit code to {email}.\nEnter it below to verify your account.").replaceAll("{email}", email);
  String newVerificationCodeSent(String email) => (_localizedValues[locale.languageCode]?["newVerificationCodeSent"] ?? "New code sent to {email}").replaceAll("{email}", email);

  // Password Reset
  String get resetPassword => _localizedValues[locale.languageCode]?["resetPassword"] ?? "Reset password";
  String get resetPasswordTitle => _localizedValues[locale.languageCode]?["resetPasswordTitle"] ?? "Reset your password";
  String get resetPasswordMessage => _localizedValues[locale.languageCode]?["resetPasswordMessage"] ?? "Enter your email address and we'll send you a code to reset your password.";
  String resetCodeMessage(String email) => _localizedValues[locale.languageCode]?["resetCodeMessage"]?.replaceAll("{email}", email) ?? "We've sent a 6-digit code to $email. Enter it below along with your new password.";
  String get resetCode => _localizedValues[locale.languageCode]?["resetCode"] ?? "Reset code";
  String get enterResetCode => _localizedValues[locale.languageCode]?["enterResetCode"] ?? "Enter reset code";
  String get sendResetCode => _localizedValues[locale.languageCode]?["sendResetCode"] ?? "Send reset code";
  String get resendCode => _localizedValues[locale.languageCode]?["resendCode"] ?? "Resend code";
  String get resetCodeSent => _localizedValues[locale.languageCode]?["resetCodeSent"] ?? "Reset code sent!";
  String get newPassword => _localizedValues[locale.languageCode]?["newPassword"] ?? "New password";
  String get enterNewPassword => _localizedValues[locale.languageCode]?["enterNewPassword"] ?? "Enter new password";
  String get confirmPassword => _localizedValues[locale.languageCode]?["confirmPassword"] ?? "Confirm password";
  String get enterPasswordAgain => _localizedValues[locale.languageCode]?["enterPasswordAgain"] ?? "Enter password again";
  String get passwordsDoNotMatch => _localizedValues[locale.languageCode]?["passwordsDoNotMatch"] ?? "Passwords do not match";
  String get passwordTooShort => _localizedValues[locale.languageCode]?["passwordTooShort"] ?? "Password must be at least 8 characters";
  String get passwordNeedsUppercase => _localizedValues[locale.languageCode]?["passwordNeedsUppercase"] ?? "Password must contain at least one uppercase letter (A-Z)";
  String get passwordNeedsLowercase => _localizedValues[locale.languageCode]?["passwordNeedsLowercase"] ?? "Password must contain at least one lowercase letter (a-z)";
  String get passwordNeedsNumber => _localizedValues[locale.languageCode]?["passwordNeedsNumber"] ?? "Password must contain at least one number (0-9)";
  String get passwordNeedsSpecial => _localizedValues[locale.languageCode]?["passwordNeedsSpecial"] ?? "Password must contain at least one special character (e.g. ! @ # ?)";
  String get invalidCredentials => _localizedValues[locale.languageCode]?["invalidCredentials"] ?? "Incorrect email or password.";
  String get emailOrUsernameTaken => _localizedValues[locale.languageCode]?["emailOrUsernameTaken"] ?? "This email or username is already taken.";
  String get passwordResetSuccess => _localizedValues[locale.languageCode]?["passwordResetSuccess"] ?? "Password reset successfully!";
  String get pleaseEnterResetCode => _localizedValues[locale.languageCode]?["pleaseEnterResetCode"] ?? "Please enter the reset code";
  String get pleaseEnterPassword => _localizedValues[locale.languageCode]?["pleaseEnterPassword"] ?? "Please enter a password";
  String get pleaseEnterEmail => _localizedValues[locale.languageCode]?["pleaseEnterEmail"] ?? "Please enter your email address";
  String get invalidEmail => _localizedValues[locale.languageCode]?["invalidEmail"] ?? "Please enter a valid email address";
  String get backToLogin => _localizedValues[locale.languageCode]?["backToLogin"] ?? "Back to login";
  String get enterEmail => _localizedValues[locale.languageCode]?["enterEmail"] ?? "Enter your email";

  // Username Selection (Google OAuth)
  String get welcomeToYummy => _localizedValues[locale.languageCode]?["welcomeToYummy"] ?? "Welcome to Yummy!";
  String get chooseYourUsername => _localizedValues[locale.languageCode]?["chooseYourUsername"] ?? "Choose your username to complete signup";
  String get enterUsername => _localizedValues[locale.languageCode]?["enterUsername"] ?? "Enter username";
  String get usernameRequired => _localizedValues[locale.languageCode]?["usernameRequired"] ?? "Username is required";
  String get usernameTooShort => _localizedValues[locale.languageCode]?["usernameTooShort"] ?? "Username must be at least 3 characters";
  String get usernameTooLong => _localizedValues[locale.languageCode]?["usernameTooLong"] ?? "Username must be at most 30 characters";
  String get usernameInvalidCharacters => _localizedValues[locale.languageCode]?["usernameInvalidCharacters"] ?? "Username can only contain letters, numbers, and underscores";
  String get usernameHelper => _localizedValues[locale.languageCode]?["usernameHelper"] ?? "3-30 characters, letters, numbers, and underscores only";
  String get usernameInfo => _localizedValues[locale.languageCode]?["usernameInfo"] ?? "Your username is permanent and cannot be changed later. Choose wisely!";
  String get continueButton => _localizedValues[locale.languageCode]?["continueButton"] ?? "Continue";
  String get usernameTaken => _localizedValues[locale.languageCode]?["usernameTaken"] ?? "Username is already taken. Please choose another.";
  String get sessionExpired => _localizedValues[locale.languageCode]?["sessionExpired"] ?? "Session expired. Please sign in again.";
  String get completeYourProfile => _localizedValues[locale.languageCode]?["completeYourProfile"] ?? "Complete your profile to get started";
  String get profileSetupInfo => _localizedValues[locale.languageCode]?["profileSetupInfo"] ?? "Your username is permanent and cannot be changed. Display name and bio can be updated anytime from your profile.";

  // Shopping List Sharing
  String get manageSharing => _localizedValues[locale.languageCode]?["manageSharing"] ?? "Manage sharing";

  // Shopping List
  String get shoppingList => _localizedValues[locale.languageCode]?["shoppingList"] ?? "Shopping list";
  String get syncing => _localizedValues[locale.languageCode]?["syncing"] ?? "Syncing…";
  String get updateAvailableTitle => _localizedValues[locale.languageCode]?["updateAvailableTitle"] ?? "Update available";
  String updateAvailableMessage(String version) => (_localizedValues[locale.languageCode]?["updateAvailableMessage"] ?? "Version {version} is available. Please update the app to continue.").replaceAll("{version}", version);
  String get updateNow => _localizedValues[locale.languageCode]?["updateNow"] ?? "Update";
  String get manageYourShoppingList => _localizedValues[locale.languageCode]?["manageYourShoppingList"] ?? "Manage your shopping list";
  String get emptyShoppingList => _localizedValues[locale.languageCode]?["emptyShoppingList"] ?? "Shopping list is empty";
  String get emptyShoppingListMessage => _localizedValues[locale.languageCode]?["emptyShoppingListMessage"] ?? "Add ingredients from recipes to create your shopping list";
  String get totalItems => _localizedValues[locale.languageCode]?["totalItems"] ?? "Total items";
  String get checked => _localizedValues[locale.languageCode]?["checked"] ?? "Checked";
  String get remaining => _localizedValues[locale.languageCode]?["remaining"] ?? "Remaining";
  String get clearChecked => _localizedValues[locale.languageCode]?["clearChecked"] ?? "Clear";
  String shoppingItemsCount(int checked, int total) =>
      (_localizedValues[locale.languageCode]?["shoppingItemsCount"] ?? "{checked}/{total} items")
          .replaceAll("{checked}", checked.toString())
          .replaceAll("{total}", total.toString());

  String get clearCheckedItems => _localizedValues[locale.languageCode]?["clearCheckedItems"] ?? "Clear checked items?";
  String get clearCheckedItemsMessage => _localizedValues[locale.languageCode]?["clearCheckedItemsMessage"] ?? "This will remove all checked items from your shopping list.";
  String get clearAllItems => _localizedValues[locale.languageCode]?["clearAllItems"] ?? "Clear all items?";
  String get clearAllItemsMessage => _localizedValues[locale.languageCode]?["clearAllItemsMessage"] ?? "This will remove all items from your shopping list. This action cannot be undone.";
  String get clear => _localizedValues[locale.languageCode]?["clear"] ?? "Clear";
  String get removeRecipeItems => _localizedValues[locale.languageCode]?["removeRecipeItems"] ?? "Remove recipe items?";
  String get removeRecipeItemsMessage => _localizedValues[locale.languageCode]?["removeRecipeItemsMessage"] ?? "Remove all items from {recipe}?";
  String get remove => _localizedValues[locale.languageCode]?["remove"] ?? "Remove";
  String get checkAll => _localizedValues[locale.languageCode]?["checkAll"] ?? "Check all";
  String get uncheckAll => _localizedValues[locale.languageCode]?["uncheckAll"] ?? "Uncheck all";
  String get removeRecipe => _localizedValues[locale.languageCode]?["removeRecipe"] ?? "Remove recipe";
  String get addToShoppingList => _localizedValues[locale.languageCode]?["addToShoppingList"] ?? "Add to list";
  String get nItemsAddedToList => _localizedValues[locale.languageCode]?["nItemsAddedToList"] ?? "{n} items added to shopping list";
  String get view => _localizedValues[locale.languageCode]?["view"] ?? "View";

  // App Tour
  String get tourWelcomeTitle => _localizedValues[locale.languageCode]?["tourWelcomeTitle"] ?? "Welcome to Yummy!";
  String get tourPickIngredients => _localizedValues[locale.languageCode]?["tourPickIngredients"] ?? "What do you have at home? Pick at least four and we'll show you what you can cook.";
  String tourPickMore(int n) => (_localizedValues[locale.languageCode]?["tourPickMore"] ?? "Pick {n} more for better matches").replaceAll("{n}", "$n");
  String get tourShowRecipes => _localizedValues[locale.languageCode]?["tourShowRecipes"] ?? "Show recipes";
  String get tourClosest => _localizedValues[locale.languageCode]?["tourClosest"] ?? "These are the closest to what you have";
  String tourMatchTitle(int percent, int have, int total) =>
      (_localizedValues[locale.languageCode]?["tourMatchTitle"] ?? "{percent}%: you have {have} of {total} ingredients")
          .replaceAll("{percent}", "$percent")
          .replaceAll("{have}", "$have")
          .replaceAll("{total}", "$total");
  String get tourMatchMissing => _localizedValues[locale.languageCode]?["tourMatchMissing"] ?? "What's missing is in red.";
  String get tourMatchMore => _localizedValues[locale.languageCode]?["tourMatchMore"] ?? "Tap “Change” and add what else you have for better matches.";
  String get tourAnythingElse => _localizedValues[locale.languageCode]?["tourAnythingElse"] ?? "Have anything else?";
  String get tourAddMore => _localizedValues[locale.languageCode]?["tourAddMore"] ?? "Tap “Change” and add it. Adding several? Separate them with commas: onion, tomato";
  String get tourDoneTitle => _localizedValues[locale.languageCode]?["tourDoneTitle"] ?? "You're all set";
  String get tourDoneDescription => _localizedValues[locale.languageCode]?["tourDoneDescription"] ?? "You can always search by ingredients here.";
  String get howYummyWorks => _localizedValues[locale.languageCode]?["howYummyWorks"] ?? "How Yummy works";
  String get gotIt => _localizedValues[locale.languageCode]?["gotIt"] ?? "Got it";

  // Email verification gate (bottom sheet shown before gated actions)
  String get emailGateTitle => _localizedValues[locale.languageCode]?["emailGateTitle"] ?? "Verify your email first";
  String emailGateMessage(String email) => (_localizedValues[locale.languageCode]?["emailGateMessage"] ?? "To continue, please verify your email address ({email}).").replaceAll("{email}", email);
  String get emailGateButton => _localizedValues[locale.languageCode]?["emailGateButton"] ?? "Verify email";

  // Push notification permission prompt
  String get pushPromptTitle => _localizedValues[locale.languageCode]?["pushPromptTitle"] ?? "New Georgian recipes";
  String get pushPromptDescription => _localizedValues[locale.languageCode]?["pushPromptDescription"] ?? "Enable notifications and never miss new Georgian dishes.";
  String get pushPromptAllow => _localizedValues[locale.languageCode]?["pushPromptAllow"] ?? "Enable notifications";

  // ATT permission sheet
  String get attPermissionTitle => _localizedValues[locale.languageCode]?["attPermissionTitle"] ?? "Personalized experience";
  String get attPermissionSubtitle => _localizedValues[locale.languageCode]?["attPermissionSubtitle"] ?? "Yummy uses ads to keep the app free. Allowing tracking helps us show you ads that are actually relevant to you.";
  String get attPermissionBenefit1 => _localizedValues[locale.languageCode]?["attPermissionBenefit1"] ?? "Fewer irrelevant ads";
  String get attPermissionBenefit1Description => _localizedValues[locale.languageCode]?["attPermissionBenefit1Description"] ?? "See ads that match your interests instead of random ones";
  String get attPermissionBenefit2 => _localizedValues[locale.languageCode]?["attPermissionBenefit2"] ?? "Better overall experience";
  String get attPermissionBenefit2Description => _localizedValues[locale.languageCode]?["attPermissionBenefit2Description"] ?? "Help keep the app free and support a better in-app experience";
  String get attPermissionNote => _localizedValues[locale.languageCode]?["attPermissionNote"] ?? "Your data is never sold. This only improves your in-app experience.";
  String get attPermissionAllow => _localizedValues[locale.languageCode]?["attPermissionAllow"] ?? "Continue";
  String get attPermissionSkip => _localizedValues[locale.languageCode]?["attPermissionSkip"] ?? "No thanks";
  String get attPermissionTapAllow => _localizedValues[locale.languageCode]?["attPermissionTapAllow"] ?? "Tap \"Allow\"";

  // Date and Time - Month names
  String get monthJanuary => _localizedValues[locale.languageCode]?["monthJanuary"] ?? "January";
  String get monthFebruary => _localizedValues[locale.languageCode]?["monthFebruary"] ?? "February";
  String get monthMarch => _localizedValues[locale.languageCode]?["monthMarch"] ?? "March";
  String get monthApril => _localizedValues[locale.languageCode]?["monthApril"] ?? "April";
  String get monthMay => _localizedValues[locale.languageCode]?["monthMay"] ?? "May";
  String get monthJune => _localizedValues[locale.languageCode]?["monthJune"] ?? "June";
  String get monthJuly => _localizedValues[locale.languageCode]?["monthJuly"] ?? "July";
  String get monthAugust => _localizedValues[locale.languageCode]?["monthAugust"] ?? "August";
  String get monthSeptember => _localizedValues[locale.languageCode]?["monthSeptember"] ?? "September";
  String get monthOctober => _localizedValues[locale.languageCode]?["monthOctober"] ?? "October";
  String get monthNovember => _localizedValues[locale.languageCode]?["monthNovember"] ?? "November";
  String get monthDecember => _localizedValues[locale.languageCode]?["monthDecember"] ?? "December";

  // Date and Time - Abbreviated month names
  String get monthJan => _localizedValues[locale.languageCode]?["monthJan"] ?? "Jan";
  String get monthFeb => _localizedValues[locale.languageCode]?["monthFeb"] ?? "Feb";
  String get monthMar => _localizedValues[locale.languageCode]?["monthMar"] ?? "Mar";
  String get monthApr => _localizedValues[locale.languageCode]?["monthApr"] ?? "Apr";
  String get monthMayShort => _localizedValues[locale.languageCode]?["monthMayShort"] ?? "May";
  String get monthJun => _localizedValues[locale.languageCode]?["monthJun"] ?? "Jun";
  String get monthJul => _localizedValues[locale.languageCode]?["monthJul"] ?? "Jul";
  String get monthAug => _localizedValues[locale.languageCode]?["monthAug"] ?? "Aug";
  String get monthSep => _localizedValues[locale.languageCode]?["monthSep"] ?? "Sep";
  String get monthOct => _localizedValues[locale.languageCode]?["monthOct"] ?? "Oct";
  String get monthNov => _localizedValues[locale.languageCode]?["monthNov"] ?? "Nov";
  String get monthDec => _localizedValues[locale.languageCode]?["monthDec"] ?? "Dec";

  // Sharing
  String get share => _localizedValues[locale.languageCode]?["share"] ?? "Share";
  String get shareRecipe => _localizedValues[locale.languageCode]?["shareRecipe"] ?? "Share recipe";
  String get shareShoppingList => _localizedValues[locale.languageCode]?["shareShoppingList"] ?? "Share shopping list";
  String get sharedWith => _localizedValues[locale.languageCode]?["sharedWith"] ?? "Shared with";
  String sharedWithNPeople(int count) => count == 1
      ? (_localizedValues[locale.languageCode]?["sharedWithNPeopleSingular"]?.replaceAll("{count}", count.toString()) ?? "Shared with $count person")
      : (_localizedValues[locale.languageCode]?["sharedWithNPeoplePlural"]?.replaceAll("{count}", count.toString()) ?? "Shared with $count people");
  String get sharedBy => _localizedValues[locale.languageCode]?["sharedBy"] ?? "Shared by";
  String get unshare => _localizedValues[locale.languageCode]?["unshare"] ?? "Unshare";
  String get selectFollowers => _localizedValues[locale.languageCode]?["selectFollowers"] ?? "Select followers to share with";
  String get searchFollowers => _localizedValues[locale.languageCode]?["searchFollowers"] ?? "Search followers";
  String get noFollowersToShareWith => _localizedValues[locale.languageCode]?["noFollowersToShareWith"] ?? "No followers to share with";
  String get alreadyShared => _localizedValues[locale.languageCode]?["alreadyShared"] ?? "Already shared";
  String get shareWithPeople => _localizedValues[locale.languageCode]?["shareWithPeople"] ?? "Share with";
  String shareWithNPeople(int count) => count == 1
      ? (_localizedValues[locale.languageCode]?["shareWithNPeopleSingular"]?.replaceAll("{count}", count.toString()) ?? "Share with $count person")
      : (_localizedValues[locale.languageCode]?["shareWithNPeoplePlural"]?.replaceAll("{count}", count.toString()) ?? "Share with $count people");
  String get shareType => _localizedValues[locale.languageCode]?["shareType"] ?? "Share type";
  String get readOnly => _localizedValues[locale.languageCode]?["readOnly"] ?? "Read-only";
  String get collaborative => _localizedValues[locale.languageCode]?["collaborative"] ?? "Collaborative";
  String get readOnlyDescription => _localizedValues[locale.languageCode]?["readOnlyDescription"] ?? "Others can view but not edit";
  String get collaborativeDescription => _localizedValues[locale.languageCode]?["collaborativeDescription"] ?? "Others can check/uncheck items";
  String get sharedRecipes => _localizedValues[locale.languageCode]?["sharedRecipes"] ?? "Shared recipes";
  String get likedRecipes => _localizedValues[locale.languageCode]?["likedRecipes"] ?? "Liked recipes";
  String get sharedShoppingLists => _localizedValues[locale.languageCode]?["sharedShoppingLists"] ?? "Shared shopping lists";
  String get recipesSharedWithYou => _localizedValues[locale.languageCode]?["recipesSharedWithYou"] ?? "Recipes shared with you";
  String get listsSharedWithYou => _localizedValues[locale.languageCode]?["listsSharedWithYou"] ?? "Shopping lists shared with you";
  String get noSharedRecipes => _localizedValues[locale.languageCode]?["noSharedRecipes"] ?? "No recipes shared with you yet";
  String get noSharedShoppingLists => _localizedValues[locale.languageCode]?["noSharedShoppingLists"] ?? "No shopping lists shared with you yet";
  String get recipeSharedSuccess => _localizedValues[locale.languageCode]?["recipeSharedSuccess"] ?? "Recipe shared successfully!";
  String get shoppingListSharedSuccess => _localizedValues[locale.languageCode]?["shoppingListSharedSuccess"] ?? "Shopping list shared successfully!";
  String get unshareConfirmation => _localizedValues[locale.languageCode]?["unshareConfirmation"] ?? "Access removed";
  String get viewSharedWith => _localizedValues[locale.languageCode]?["viewSharedWith"] ?? "View who can access";
  String get shoppingListOf => _localizedValues[locale.languageCode]?["shoppingListOf"] ?? "Shopping list of";
  String get notSharedWithAnyone => _localizedValues[locale.languageCode]?["notSharedWithAnyone"] ?? "Not shared with anyone";
  String get removeAccess => _localizedValues[locale.languageCode]?["removeAccess"] ?? "Remove access";
  String get removeAccessConfirm => _localizedValues[locale.languageCode]?["removeAccessConfirm"] ?? "Are you sure you want to remove access for this user?";
  String get viewOnlyList => _localizedValues[locale.languageCode]?["viewOnlyList"] ?? "View-only list";
  String get collaborativeList => _localizedValues[locale.languageCode]?["collaborativeList"] ?? "Collaborative list";
  String get cannotModifyReadOnly => _localizedValues[locale.languageCode]?["cannotModifyReadOnly"] ?? "This list is view-only. You cannot modify items.";
  String get canCheckItemsCollaborative => _localizedValues[locale.languageCode]?["canCheckItemsCollaborative"] ?? "You can check/uncheck items to help manage this list.";
  String get selectRecipesToShare => _localizedValues[locale.languageCode]?["selectRecipesToShare"] ?? "Select recipes to share";
  String get selectRecipesDescription => _localizedValues[locale.languageCode]?["selectRecipesDescription"] ?? "Choose which recipe ingredients to share with your followers";
  String get noRecipesInShoppingList => _localizedValues[locale.languageCode]?["noRecipesInShoppingList"] ?? "No recipes in shopping list";
  String get selectRecipes => _localizedValues[locale.languageCode]?["selectRecipes"] ?? "Select recipes";
  String get shareSelectedRecipes => _localizedValues[locale.languageCode]?["shareSelectedRecipes"] ?? "Share selected recipes";
  String get removeSharedRecipe => _localizedValues[locale.languageCode]?["removeSharedRecipe"] ?? "Remove shared recipe";
  String get removeSharedRecipeConfirm => _localizedValues[locale.languageCode]?["removeSharedRecipeConfirm"] ?? "Remove this recipe from your shared recipes? This won't affect the original recipe.";
  String get sharedRecipeRemoved => _localizedValues[locale.languageCode]?["sharedRecipeRemoved"] ?? "Recipe removed from your shared list";
  String get removeSharedList => _localizedValues[locale.languageCode]?["removeSharedList"] ?? "Remove shared list";
  String get removeSharedListConfirm => _localizedValues[locale.languageCode]?["removeSharedListConfirm"] ?? "Remove this shopping list from your shared lists? This won't affect the owner's list.";

  // Date and Time - Relative time
  String get timeJustNow => _localizedValues[locale.languageCode]?["timeJustNow"] ?? "Just now";
  String get timeMinutesAgo => _localizedValues[locale.languageCode]?["timeMinutesAgo"] ?? "m ago";
  String get timeHoursAgo => _localizedValues[locale.languageCode]?["timeHoursAgo"] ?? "h ago";
  String get timeDaysAgo => _localizedValues[locale.languageCode]?["timeDaysAgo"] ?? "d ago";
  String get timeWeeksAgo => _localizedValues[locale.languageCode]?["timeWeeksAgo"] ?? "w ago";

  // Reporting
  String get report => _localizedValues[locale.languageCode]?["report"] ?? "Report";
  String get reportRecipe => _localizedValues[locale.languageCode]?["reportRecipe"] ?? "Report recipe";
  String get reportComment => _localizedValues[locale.languageCode]?["reportComment"] ?? "Report comment";
  String get reportUser => _localizedValues[locale.languageCode]?["reportUser"] ?? "Report user";
  String get reportContent => _localizedValues[locale.languageCode]?["reportContent"] ?? "Report content";
  String get reportReason => _localizedValues[locale.languageCode]?["reportReason"] ?? "Report reason";
  String get whyReporting => _localizedValues[locale.languageCode]?["whyReporting"] ?? "Why are you reporting this?";
  String get selectReportReason => _localizedValues[locale.languageCode]?["selectReportReason"] ?? "Select a reason";
  String get reportReasonSpam => _localizedValues[locale.languageCode]?["reportReasonSpam"] ?? "Spam or misleading content";
  String get reportReasonInappropriate => _localizedValues[locale.languageCode]?["reportReasonInappropriate"] ?? "Inappropriate or offensive content";
  String get reportReasonHarassment => _localizedValues[locale.languageCode]?["reportReasonHarassment"] ?? "Harassment or bullying";
  String get reportReasonCopyright => _localizedValues[locale.languageCode]?["reportReasonCopyright"] ?? "Copyright violation";
  String get reportReasonMisinformation => _localizedValues[locale.languageCode]?["reportReasonMisinformation"] ?? "Misinformation or harmful advice";
  String get reportReasonOther => _localizedValues[locale.languageCode]?["reportReasonOther"] ?? "Other";
  String get reportAdditionalDetails => _localizedValues[locale.languageCode]?["reportAdditionalDetails"] ?? "Additional details (optional)";
  String get reportAdditionalDetailsHint => _localizedValues[locale.languageCode]?["reportAdditionalDetailsHint"] ?? "Provide more context if needed";
  String get reportSubmit => _localizedValues[locale.languageCode]?["reportSubmit"] ?? "Submit report";
  String get reportSubmitting => _localizedValues[locale.languageCode]?["reportSubmitting"] ?? "Submitting...";
  String get reportSuccess => _localizedValues[locale.languageCode]?["reportSuccess"] ?? "Report submitted successfully";
  String get reportSuccessMessage => _localizedValues[locale.languageCode]?["reportSuccessMessage"] ?? "Thank you for your report. We'll review it as soon as possible.";
  String get reportFailed => _localizedValues[locale.languageCode]?["reportFailed"] ?? "Failed to submit report";
  String get reportContentNotFound => _localizedValues[locale.languageCode]?["reportContentNotFound"] ?? "Content not found";
  String get reportLoginRequired => _localizedValues[locale.languageCode]?["reportLoginRequired"] ?? "Please log in to report content";
  String get reportPleaseSelectReason => _localizedValues[locale.languageCode]?["reportPleaseSelectReason"] ?? "Please select a reason for reporting";

  // Ban / Account restrictions
  String get accountPermanentlyBanned => _localizedValues[locale.languageCode]?["accountPermanentlyBanned"] ?? "Account permanently suspended";
  String get accountPermanentlyBannedMessage => _localizedValues[locale.languageCode]?["accountPermanentlyBannedMessage"] ?? "Your account has been permanently suspended due to repeated violations of our community guidelines.";
  String get accountSoftBanned => _localizedValues[locale.languageCode]?["accountSoftBanned"] ?? "Account temporarily suspended";
  String accountSoftBannedUntil(String date) => (_localizedValues[locale.languageCode]?["accountSoftBannedUntil"] ?? "Your account is suspended until {date}. You can browse but cannot post or comment.").replaceAll("{date}", date);
  String get cannotPostWhileBanned => _localizedValues[locale.languageCode]?["cannotPostWhileBanned"] ?? "You cannot post while your account is suspended";
  String get cannotCommentWhileBanned => _localizedValues[locale.languageCode]?["cannotCommentWhileBanned"] ?? "You cannot comment while your account is suspended";
  String get violationWarning2 => _localizedValues[locale.languageCode]?["violationWarning2"] ?? "Warning: 1 more violation will result in a 7-day suspension";
  String get violationWarning5 => _localizedValues[locale.languageCode]?["violationWarning5"] ?? "Warning: 1 more violation will result in a permanent ban";
  String get ok => _localizedValues[locale.languageCode]?["ok"] ?? "OK";
  String get reportConfirmTitle => _localizedValues[locale.languageCode]?["reportConfirmTitle"] ?? "Submit report?";
  String get reportConfirmMessage => _localizedValues[locale.languageCode]?["reportConfirmMessage"] ?? "Are you sure you want to report this content? This action helps keep our community safe.";
  String get flaggedContent => _localizedValues[locale.languageCode]?["flaggedContent"] ?? "Flagged content";
  String get flaggedContentMessage => _localizedValues[locale.languageCode]?["flaggedContentMessage"] ?? "This content has been flagged by multiple users";
  String get showAnyway => _localizedValues[locale.languageCode]?["showAnyway"] ?? "Show anyway";

  // Recipe Categories
  String get categories => _localizedValues[locale.languageCode]?["categories"] ?? "Categories";
  String get allCategories => _localizedValues[locale.languageCode]?["allCategories"] ?? "All";
  String get categoryBreakfast => _localizedValues[locale.languageCode]?["categoryBreakfast"] ?? "Breakfast";
  String get categoryLunch => _localizedValues[locale.languageCode]?["categoryLunch"] ?? "Lunch";
  String get categoryDinner => _localizedValues[locale.languageCode]?["categoryDinner"] ?? "Dinner";
  String get categoryDessert => _localizedValues[locale.languageCode]?["categoryDessert"] ?? "Dessert";
  String get categorySnack => _localizedValues[locale.languageCode]?["categorySnack"] ?? "Snack";
  String get categoryAppetizer => _localizedValues[locale.languageCode]?["categoryAppetizer"] ?? "Appetizer";
  String get categorySoup => _localizedValues[locale.languageCode]?["categorySoup"] ?? "Soup";
  String get categorySalad => _localizedValues[locale.languageCode]?["categorySalad"] ?? "Salad";
  String get categoryDrinks => _localizedValues[locale.languageCode]?["categoryDrinks"] ?? "Drinks";
  String get categoryQuickMeals => _localizedValues[locale.languageCode]?["categoryQuickMeals"] ?? "Quick meals";
  String get categoryHealthy => _localizedValues[locale.languageCode]?["categoryHealthy"] ?? "Healthy";

  // Dietary Preferences
  String get dietaryPreferences => _localizedValues[locale.languageCode]?["dietaryPreferences"] ?? "Dietary";
  String get dietaryVegan => _localizedValues[locale.languageCode]?["dietaryVegan"] ?? "Vegan";
  String get dietaryVegetarian => _localizedValues[locale.languageCode]?["dietaryVegetarian"] ?? "Vegetarian";
  String get dietaryGlutenFree => _localizedValues[locale.languageCode]?["dietaryGlutenFree"] ?? "Gluten-free";
  String get dietaryDairyFree => _localizedValues[locale.languageCode]?["dietaryDairyFree"] ?? "Dairy-free";
  String get dietaryKeto => _localizedValues[locale.languageCode]?["dietaryKeto"] ?? "Keto";
  String get dietaryLowCarb => _localizedValues[locale.languageCode]?["dietaryLowCarb"] ?? "Low carb";
  String get dietaryHighProtein => _localizedValues[locale.languageCode]?["dietaryHighProtein"] ?? "High protein";
  String get dietarySugarFree => _localizedValues[locale.languageCode]?["dietarySugarFree"] ?? "Sugar-free";
  String get dietaryNutFree => _localizedValues[locale.languageCode]?["dietaryNutFree"] ?? "Nut-free";
  String get dietaryPaleo => _localizedValues[locale.languageCode]?["dietaryPaleo"] ?? "Paleo";

  // Comments Screen
  String get deleteCommentTitle => _localizedValues[locale.languageCode]?["deleteCommentTitle"] ?? "Delete comment?";
  String get deleteCommentMessage => _localizedValues[locale.languageCode]?["deleteCommentMessage"] ?? "This will also delete all replies to this comment.";
  String get youLabel => _localizedValues[locale.languageCode]?["youLabel"] ?? "You";
  String get replyAction => _localizedValues[locale.languageCode]?["replyAction"] ?? "Reply";
  String get hideReplies => _localizedValues[locale.languageCode]?["hideReplies"] ?? "Hide";
  String get noCommentsYet => _localizedValues[locale.languageCode]?["noCommentsYet"] ?? "No comments yet";
  String get beFirstToComment => _localizedValues[locale.languageCode]?["beFirstToComment"] ?? "Be the first to share your thoughts!";
  String get couldntLoadComments => _localizedValues[locale.languageCode]?["couldntLoadComments"] ?? "Couldn't load comments";
  String get replyingTo => _localizedValues[locale.languageCode]?["replyingTo"] ?? "Replying to ";
  String get writeAReply => _localizedValues[locale.languageCode]?["writeAReply"] ?? "Write a reply...";
  String get shareYourThoughts => _localizedValues[locale.languageCode]?["shareYourThoughts"] ?? "Share your thoughts...";
  String get postComment => _localizedValues[locale.languageCode]?["postComment"] ?? "Post comment";
  String get logInToComment => _localizedValues[locale.languageCode]?["logInToComment"] ?? "Log in to comment";
  String commentCount(int count) => count == 1
      ? (_localizedValues[locale.languageCode]?["commentCountSingular"]?.replaceAll("{count}", count.toString()) ?? "$count comment")
      : (_localizedValues[locale.languageCode]?["commentCountPlural"]?.replaceAll("{count}", count.toString()) ?? "$count comments");
  String replyCount(int count) => count == 1
      ? (_localizedValues[locale.languageCode]?["replyCountSingular"]?.replaceAll("{count}", count.toString()) ?? "$count reply")
      : (_localizedValues[locale.languageCode]?["replyCountPlural"]?.replaceAll("{count}", count.toString()) ?? "$count replies");
  String showMoreReplies(int count) => count == 1
      ? (_localizedValues[locale.languageCode]?["showMoreRepliesSingular"]?.replaceAll("{count}", count.toString()) ?? "Show $count more reply")
      : (_localizedValues[locale.languageCode]?["showMoreRepliesPlural"]?.replaceAll("{count}", count.toString()) ?? "Show $count more replies");

  // Delete account
  String get deleteAccount => _localizedValues[locale.languageCode]?["deleteAccount"] ?? "Delete account";
  String get deleteAccountWarning => _localizedValues[locale.languageCode]?["deleteAccountWarning"] ?? "This will permanently delete your account and all your data. This action cannot be undone.";
  String get deleteAccountConfirmTitle => _localizedValues[locale.languageCode]?["deleteAccountConfirmTitle"] ?? "Are you sure?";
  String get deleteAccountTypeDelete => _localizedValues[locale.languageCode]?["deleteAccountTypeDelete"] ?? 'Type "DELETE" to confirm';
  String get accountDeletedSuccessfully => _localizedValues[locale.languageCode]?["accountDeletedSuccessfully"] ?? "Account deleted successfully";

  // Block / unblock
  String get blockUser => _localizedValues[locale.languageCode]?["blockUser"] ?? "Block user";
  String get unblockUser => _localizedValues[locale.languageCode]?["unblockUser"] ?? "Unblock user";
  String blockUserConfirm(String username) => _localizedValues[locale.languageCode]?["blockUserConfirm"]?.replaceAll("{username}", username) ?? "Are you sure you want to block @$username?";
  String get userBlocked => _localizedValues[locale.languageCode]?["userBlocked"] ?? "User blocked";
  String get userUnblocked => _localizedValues[locale.languageCode]?["userUnblocked"] ?? "User unblocked";

  // Follow/unfollow
  String get follow => _localizedValues[locale.languageCode]?["follow"] ?? "Follow";
  String get followingUser => _localizedValues[locale.languageCode]?["followingUser"] ?? "Following";
  String nowFollowingUser(String username) => _localizedValues[locale.languageCode]?["nowFollowingUser"]?.replaceAll("{username}", username) ?? "Now following $username";
  String unfollowedUser(String username) => _localizedValues[locale.languageCode]?["unfollowedUser"]?.replaceAll("{username}", username) ?? "Unfollowed $username";

  // Login required messages
  String get logInToViewProfiles => _localizedValues[locale.languageCode]?["logInToViewProfiles"] ?? "Log in to view profiles";

  // Privacy
  String get followersListPrivate => _localizedValues[locale.languageCode]?["followersListPrivate"] ?? "This user's followers list is private";
  String get followingListPrivate => _localizedValues[locale.languageCode]?["followingListPrivate"] ?? "This user's following list is private";

  // Expandable text
  String get showMore => _localizedValues[locale.languageCode]?["showMore"] ?? "more";
  String get showLess => _localizedValues[locale.languageCode]?["showLess"] ?? "less";
  String nMore(int count) => _localizedValues[locale.languageCode]?["nMore"]?.replaceAll("{count}", count.toString()) ?? "+$count more";

  // Verification
  String get verificationCodeMustBe6Digits => _localizedValues[locale.languageCode]?["verificationCodeMustBe6Digits"] ?? "Verification code must be exactly 6 digits";
  String get resetCodeMustBe6Digits => _localizedValues[locale.languageCode]?["resetCodeMustBe6Digits"] ?? "Reset code must be exactly 6 digits";

  // Pantry / ingredients
  String get addAtLeastOneIngredient => _localizedValues[locale.languageCode]?["addAtLeastOneIngredient"] ?? "Please add at least one ingredient";

  // Sharing
  String get recipeNotSharedWithAnyone => _localizedValues[locale.languageCode]?["recipeNotSharedWithAnyone"] ?? "This recipe is not shared with anyone";

  // Success messages
  String get allNotificationsMarkedAsRead => _localizedValues[locale.languageCode]?["allNotificationsMarkedAsRead"] ?? "All notifications marked as read";
  String get profileUpdatedSuccessfully => _localizedValues[locale.languageCode]?["profileUpdatedSuccessfully"] ?? "Profile updated successfully";
  String get avatarUpdatedSuccessfully => _localizedValues[locale.languageCode]?["avatarUpdatedSuccessfully"] ?? "Avatar updated successfully";
  String get avatarRemovedSuccessfully => _localizedValues[locale.languageCode]?["avatarRemovedSuccessfully"] ?? "Avatar removed successfully";
  String get privacySettingsUpdated => _localizedValues[locale.languageCode]?["privacySettingsUpdated"] ?? "Privacy settings updated";

  // Notification empty states
  String get noUnreadNotifications => _localizedValues[locale.languageCode]?["noUnreadNotifications"] ?? "No unread notifications";
  String get noNotifications => _localizedValues[locale.languageCode]?["noNotifications"] ?? "No notifications";
  String get allCaughtUp => _localizedValues[locale.languageCode]?["allCaughtUp"] ?? "You're all caught up!";
  String get notificationsEmptyDescription => _localizedValues[locale.languageCode]?["notificationsEmptyDescription"] ?? "You'll see notifications here when someone interacts with your content";

  // Profile empty states
  String get noRecipesYet => _localizedValues[locale.languageCode]?["noRecipesYet"] ?? "No recipes yet";
  String get createYourFirstRecipe => _localizedValues[locale.languageCode]?["createYourFirstRecipe"] ?? "Create your first recipe!";
  String get userNoRecipesYet => _localizedValues[locale.languageCode]?["userNoRecipesYet"] ?? "This user hasn't created any recipes yet";
  String recipeCount(int count) =>
      (_localizedValues[locale.languageCode]?["recipeCount"] ?? "{count} recipes").replaceAll("{count}", count.toString());
  String get noLikedRecipesYet => _localizedValues[locale.languageCode]?["noLikedRecipesYet"] ?? "No liked recipes yet";
  String get likedRecipesEmptyDescription => _localizedValues[locale.languageCode]?["likedRecipesEmptyDescription"] ?? "Recipes you like will appear here";
  String get select => _localizedValues[locale.languageCode]?["select"] ?? "Select";
  String get moreOptions => _localizedValues[locale.languageCode]?["moreOptions"] ?? "More options";
  String get userNotFound => _localizedValues[locale.languageCode]?["userNotFound"] ?? "User not found";

  // Profile tabs

  // Follower search
  String get noFollowersFound => _localizedValues[locale.languageCode]?["noFollowersFound"] ?? "No followers found";

  // Recipe Draft
  String get draftFound => _localizedValues[locale.languageCode]?["draftFound"] ?? "Draft found";
  String get draftFoundMessage => _localizedValues[locale.languageCode]?["draftFoundMessage"] ?? "You have an unsaved recipe draft. Would you like to continue editing it?";
  String get continueDraft => _localizedValues[locale.languageCode]?["continueDraft"] ?? "Continue draft";
  String get startFresh => _localizedValues[locale.languageCode]?["startFresh"] ?? "Start fresh";

  // Create / edit recipe (docs/create-recipe-redesign.md)
  String get optional => _localizedValues[locale.languageCode]?["optional"] ?? "Optional";
  String get draftSaved => _localizedValues[locale.languageCode]?["draftSaved"] ?? "Draft saved";
  String get sectionPhotos => _localizedValues[locale.languageCode]?["sectionPhotos"] ?? "Photos";
  String get sectionBasics => _localizedValues[locale.languageCode]?["sectionBasics"] ?? "Basics";
  String get sectionDetails => _localizedValues[locale.languageCode]?["sectionDetails"] ?? "Details";
  String get sectionMethod => _localizedValues[locale.languageCode]?["sectionMethod"] ?? "Method";
  String get addPhotos => _localizedValues[locale.languageCode]?["addPhotos"] ?? "Add photos";
  String get coverPhotoHint => _localizedValues[locale.languageCode]?["coverPhotoHint"] ?? "The first photo will be the cover";
  String get coverBadge => _localizedValues[locale.languageCode]?["coverBadge"] ?? "Cover";
  String nPhotos(int n) => (_localizedValues[locale.languageCode]?["nPhotos"] ?? "{n} photos").replaceAll("{n}", "$n");
  String get removePhoto => _localizedValues[locale.languageCode]?["removePhoto"] ?? "Remove photo";
  // Photo grid (docs/recipe-photos-grid.md)
  String photoCount(int count, int max) => (_localizedValues[locale.languageCode]?["photoCount"] ?? "{count} / {max}").replaceAll("{count}", "$count").replaceAll("{max}", "$max");
  String get cropPhoto => _localizedValues[locale.languageCode]?["cropPhoto"] ?? "Crop";
  String get photoRemoved => _localizedValues[locale.languageCode]?["photoRemoved"] ?? "Photo removed";
  String get undo => _localizedValues[locale.languageCode]?["undo"] ?? "Undo";
  String get shoppingManualTab => _localizedValues[locale.languageCode]?["shoppingManualTab"] ?? "Manual";
  String get byRecipe => _localizedValues[locale.languageCode]?["byRecipe"] ?? "By recipe";
  String get byIngredient => _localizedValues[locale.languageCode]?["byIngredient"] ?? "By ingredient";
  String get asAdded => _localizedValues[locale.languageCode]?["asAdded"] ?? "As added";
  String get manualItemHint => _localizedValues[locale.languageCode]?["manualItemHint"] ?? "Add an item, e.g. milk";
  String get noUnit => _localizedValues[locale.languageCode]?["noUnit"] ?? "No unit";
  String get manualEmptyTitle => _localizedValues[locale.languageCode]?["manualEmptyTitle"] ?? "No items yet";
  String get manualEmptyBody => _localizedValues[locale.languageCode]?["manualEmptyBody"] ?? "Add things that aren't in a recipe, like milk or bread.";
  String removeMergedItems(Object name, Object n) => (_localizedValues[locale.languageCode]?["removeMergedItems"] ?? "Remove {name} ({n} items)?").replaceAll("{name}", "$name").replaceAll("{n}", "$n");
  String get exploreRecipes => _localizedValues[locale.languageCode]?["exploreRecipes"] ?? "Explore recipes";
  String get findPeople => _localizedValues[locale.languageCode]?["findPeople"] ?? "Find people";
  String get clearFilters => _localizedValues[locale.languageCode]?["clearFilters"] ?? "Clear filters";
  String get addAnItem => _localizedValues[locale.languageCode]?["addAnItem"] ?? "Add an item";
  String get startCooking => _localizedValues[locale.languageCode]?["startCooking"] ?? "Start cooking";
  String stepNOfM(Object n, Object m) => (_localizedValues[locale.languageCode]?["stepNOfM"] ?? "Step {n} of {m}").replaceAll("{n}", "$n").replaceAll("{m}", "$m");
  String get nextStep => _localizedValues[locale.languageCode]?["nextStep"] ?? "Next";
  String get previousStep => _localizedValues[locale.languageCode]?["previousStep"] ?? "Back";
  String get finishCooking => _localizedValues[locale.languageCode]?["finishCooking"] ?? "Finish";
  String get cookingDoneTitle => _localizedValues[locale.languageCode]?["cookingDoneTitle"] ?? "Done!";
  String get cookingDoneBody => _localizedValues[locale.languageCode]?["cookingDoneBody"] ?? "Mark it as cooked. Your streak counts how many days in a row you cook.";
  String get handWaveOnTooltip => _localizedValues[locale.languageCode]?["handWaveOnTooltip"] ?? "Hand wave: on";
  String get handWaveOffTooltip => _localizedValues[locale.languageCode]?["handWaveOffTooltip"] ?? "Hand wave: off";
  String get handWaveTurnedOff => _localizedValues[locale.languageCode]?["handWaveTurnedOff"] ?? "Hand wave turned off";
  String get handWaveHint => _localizedValues[locale.languageCode]?["handWaveHint"] ?? "Wave over the top of the phone for the next step. To go back, cover it with your hand for a second.";
  String get turnOff => _localizedValues[locale.languageCode]?["turnOff"] ?? "Turn off";
  String get addIngredientsToShoppingList => _localizedValues[locale.languageCode]?["addIngredientsToShoppingList"] ?? "Add to shopping list";
  String get tickWhatYouHave => _localizedValues[locale.languageCode]?["tickWhatYouHave"] ?? "Tick what you already have";
  String get addNItems => _localizedValues[locale.languageCode]?["addNItems"] ?? "Add {n} items";
  String get deselectAll => _localizedValues[locale.languageCode]?["deselectAll"] ?? "Deselect all";
  String get photosReorderHint => _localizedValues[locale.languageCode]?["photosReorderHint"] ?? "Tap a photo to crop it. To reorder, press and hold a photo for 1–2 seconds and drag it where you want.";
  String get photosDropHint => _localizedValues[locale.languageCode]?["photosDropHint"] ?? "Drop it where you want it · first place is the cover";
  String photosSkippedLimit(int n, int max) => (_localizedValues[locale.languageCode]?["photosSkippedLimit"] ?? "{n} photos weren't added — max {max}").replaceAll("{n}", "$n").replaceAll("{max}", "$max");
  String photosSkippedTooLarge(int n) => (_localizedValues[locale.languageCode]?["photosSkippedTooLarge"] ?? "{n} photos were too large and were skipped").replaceAll("{n}", "$n");
  String get processingPhotos => _localizedValues[locale.languageCode]?["processingPhotos"] ?? "Processing photos…";
  String get moveEarlier => _localizedValues[locale.languageCode]?["moveEarlier"] ?? "Move earlier";
  String get moveLater => _localizedValues[locale.languageCode]?["moveLater"] ?? "Move later";
  String get makeCover => _localizedValues[locale.languageCode]?["makeCover"] ?? "Make cover";
  String photoLabel(int n) => (_localizedValues[locale.languageCode]?["photoLabel"] ?? "Photo {n}").replaceAll("{n}", "$n");
  String get titleHint => _localizedValues[locale.languageCode]?["titleHint"] ?? "e.g. Adjarian khachapuri";
  String get descriptionHint => _localizedValues[locale.languageCode]?["descriptionHint"] ?? "What makes this dish special?";
  String get cookingTime => _localizedValues[locale.languageCode]?["cookingTime"] ?? "Cooking time";
  String get minutesShort => _localizedValues[locale.languageCode]?["minutesShort"] ?? "min";
  String get minHint => _localizedValues[locale.languageCode]?["minHint"] ?? "min";
  String get maxHint => _localizedValues[locale.languageCode]?["maxHint"] ?? "max";
  String increaseValue(String field) => (_localizedValues[locale.languageCode]?["increaseValue"] ?? "Increase {field}").replaceAll("{field}", field);
  String decreaseValue(String field) => (_localizedValues[locale.languageCode]?["decreaseValue"] ?? "Decrease {field}").replaceAll("{field}", field);
  String get addTagChip => _localizedValues[locale.languageCode]?["addTagChip"] ?? "Tag";
  String get tagsHint => _localizedValues[locale.languageCode]?["tagsHint"] ?? "Category, diet or your own";
  String get tagSearchHint => _localizedValues[locale.languageCode]?["tagSearchHint"] ?? "Search or add your own";
  String get tagCategory => _localizedValues[locale.languageCode]?["tagCategory"] ?? "Category";
  String get customTags => _localizedValues[locale.languageCode]?["customTags"] ?? "Your own";
  String tagsDone(int n) => (_localizedValues[locale.languageCode]?["tagsDone"] ?? "Done · {n}").replaceAll("{n}", "$n");
  String removeTag(String tag) => (_localizedValues[locale.languageCode]?["removeTag"] ?? "Remove {tag}").replaceAll("{tag}", tag);
  String get addIngredient => _localizedValues[locale.languageCode]?["addIngredient"] ?? "Add ingredient";
  String nIngredients(int n) => (_localizedValues[locale.languageCode]?["nIngredients"] ?? "{n} ingredients").replaceAll("{n}", "$n");
  String get amountHint => _localizedValues[locale.languageCode]?["amountHint"] ?? "Qty";
  String get otherUnit => _localizedValues[locale.languageCode]?["otherUnit"] ?? "Other";
  String get addStep => _localizedValues[locale.languageCode]?["addStep"] ?? "Add step";
  String nSteps(int n) => (_localizedValues[locale.languageCode]?["nSteps"] ?? "{n} steps").replaceAll("{n}", "$n");
  String get dragToReorder => _localizedValues[locale.languageCode]?["dragToReorder"] ?? "Drag to reorder";
  String requiredProgress(int done, int total) => (_localizedValues[locale.languageCode]?["requiredProgress"] ?? "{done} / {total} required").replaceAll("{done}", "$done").replaceAll("{total}", "$total");
  String get readyToPublish => _localizedValues[locale.languageCode]?["readyToPublish"] ?? "Ready to publish";
  String get preview => _localizedValues[locale.languageCode]?["preview"] ?? "Preview";
  String get previewSubtitle => _localizedValues[locale.languageCode]?["previewSubtitle"] ?? "This is how others will see it";
  String get publish => _localizedValues[locale.languageCode]?["publish"] ?? "Publish";
  String get edit => _localizedValues[locale.languageCode]?["edit"] ?? "Edit";

  // Nutrition
  String get nutritionFacts => _localizedValues[locale.languageCode]?["nutritionFacts"] ?? "Nutrition facts";
  String get calories => _localizedValues[locale.languageCode]?["calories"] ?? "Calories";
  String get protein => _localizedValues[locale.languageCode]?["protein"] ?? "Protein";
  String get fat => _localizedValues[locale.languageCode]?["fat"] ?? "Fat";
  String get carbs => _localizedValues[locale.languageCode]?["carbs"] ?? "Carbs";
  String get sugar => _localizedValues[locale.languageCode]?["sugar"] ?? "Sugar";
  String get kcal => _localizedValues[locale.languageCode]?["kcal"] ?? "kcal";
  String get gram => _localizedValues[locale.languageCode]?["gram"] ?? "g";
  String nutritionPartialNote(int matched, int total) =>
      (_localizedValues[locale.languageCode]?["nutritionPartialNote"] ?? "Based on {matched}/{total} ingredients")
          .replaceAll("{matched}", matched.toString())
          .replaceAll("{total}", total.toString());
  String get nutritionUnavailable => _localizedValues[locale.languageCode]?["nutritionUnavailable"] ?? "Nutrition data unavailable";
  String get nutritionNotFound => _localizedValues[locale.languageCode]?["nutritionNotFound"] ?? "Data not available";
  String get nutritionNotFoundTooltip => _localizedValues[locale.languageCode]?["nutritionNotFoundTooltip"] ?? "We were not able to find the nutrition values for this ingredient in the USDA database";
  String get nutritionNoAmount => _localizedValues[locale.languageCode]?["nutritionNoAmount"] ?? "The recipe doesn't give an exact amount";
  String get perIngredient => _localizedValues[locale.languageCode]?["perIngredient"] ?? "Per ingredient";

  // Cook streak
  String get madeIt => _localizedValues[locale.languageCode]?["madeIt"] ?? "Made it! 🔥";
  String get streakFirstDay => _localizedValues[locale.languageCode]?["streakFirstDay"] ?? "Streak started!";
  String streakNDays(int n) => (_localizedValues[locale.languageCode]?["streakNDays"] ?? "{n}-day streak!").replaceAll("{n}", n.toString());
  String get streakRecord => _localizedValues[locale.languageCode]?["streakRecord"] ?? "New record! 🏆";
  String get streakClose => _localizedValues[locale.languageCode]?["streakClose"] ?? "Close";
  String get alreadyCookedToday => _localizedValues[locale.languageCode]?["alreadyCookedToday"] ?? "Cooked today ✓";

  // Helper method to get full month names by index (1-12)
  String getMonthName(int month) {
    final months = [
      monthJanuary, monthFebruary, monthMarch, monthApril, monthMay, monthJune,
      monthJuly, monthAugust, monthSeptember, monthOctober, monthNovember, monthDecember
    ];
    return months[month - 1];
  }

  // Helper method to get abbreviated month names by index (1-12)
  String getMonthAbbr(int month) {
    final months = [
      monthJan, monthFeb, monthMar, monthApr, monthMayShort, monthJun,
      monthJul, monthAug, monthSep, monthOct, monthNov, monthDec
    ];
    return months[month - 1];
  }

  // Guest mode / account prompts
  String get authPromptTitleSave => _localizedValues[locale.languageCode]?["authPromptTitleSave"] ?? "Create an account to save recipes";
  String get authPromptTitleLike => _localizedValues[locale.languageCode]?["authPromptTitleLike"] ?? "Create an account to like recipes";
  String get authPromptTitleCook => _localizedValues[locale.languageCode]?["authPromptTitleCook"] ?? "Create an account to track what you cook";
  String get authPromptTitleCollections => _localizedValues[locale.languageCode]?["authPromptTitleCollections"] ?? "Create an account to organize collections";
  String get authPromptTitleShoppingList => _localizedValues[locale.languageCode]?["authPromptTitleShoppingList"] ?? "Create an account to use the shopping list";
  String get authPromptTitleShare => _localizedValues[locale.languageCode]?["authPromptTitleShare"] ?? "Create an account to share recipes";
  String get authPromptTitleReport => _localizedValues[locale.languageCode]?["authPromptTitleReport"] ?? "Create an account to report content";
  String get authPromptTitleBlock => _localizedValues[locale.languageCode]?["authPromptTitleBlock"] ?? "Create an account to block users";
  String get authPromptTitleNotifications => _localizedValues[locale.languageCode]?["authPromptTitleNotifications"] ?? "Create an account to get notifications";
  String get authPromptTitleFollowing => _localizedValues[locale.languageCode]?["authPromptTitleFollowing"] ?? "Create an account to see recipes from people you follow";
  String get authPromptTitleComment => _localizedValues[locale.languageCode]?["authPromptTitleComment"] ?? "Create an account to comment";
  String get authPromptTitleFollow => _localizedValues[locale.languageCode]?["authPromptTitleFollow"] ?? "Create an account to follow cooks";
  String get authPromptTitleCreate => _localizedValues[locale.languageCode]?["authPromptTitleCreate"] ?? "Create an account to share your recipes";
  String get authPromptTitleGeneric => _localizedValues[locale.languageCode]?["authPromptTitleGeneric"] ?? "Sign up or log in";
  String get authPromptBody => _localizedValues[locale.languageCode]?["authPromptBody"] ?? "It's free and takes a few seconds.";
  String get authPromptVerifyNote => _localizedValues[locale.languageCode]?["authPromptVerifyNote"] ?? "We'll email you a 6-digit code to confirm your address.";
  String get authPromptSignUpEmail => _localizedValues[locale.languageCode]?["authPromptSignUpEmail"] ?? "Sign up with email";
  String get authPromptLogIn => _localizedValues[locale.languageCode]?["authPromptLogIn"] ?? "I already have an account";
  String get notNow => _localizedValues[locale.languageCode]?["notNow"] ?? "Not now";
  String get welcomeBackTitle => _localizedValues[locale.languageCode]?["welcomeBackTitle"] ?? "Welcome back!";
  String get welcomeBackBody => _localizedValues[locale.languageCode]?["welcomeBackBody"] ?? "Your session ended. Log in again to see your saved recipes.";
  String get guestDrawerTitle => _localizedValues[locale.languageCode]?["guestDrawerTitle"] ?? "Join Yummy";
  String get guestDrawerBody => _localizedValues[locale.languageCode]?["guestDrawerBody"] ?? "Save recipes, follow cooks and share your own.";
  String get guestSignUpOrLogIn => _localizedValues[locale.languageCode]?["guestSignUpOrLogIn"] ?? "Sign up or log in";
  String get guestNotificationsTitle => _localizedValues[locale.languageCode]?["guestNotificationsTitle"] ?? "Stay in the loop";
  String get guestNotificationsBody => _localizedValues[locale.languageCode]?["guestNotificationsBody"] ?? "Create an account to get notified when people like and comment on your recipes.";

  // Pantry search notices
  String pantryRelaxedNotice(int n) => (_localizedValues[locale.languageCode]?["pantryRelaxedNotice"] ?? "No recipe reaches {n}% — showing the closest matches").replaceAll("{n}", "$n");
  String pantryCorrection(String from, String to) => (_localizedValues[locale.languageCode]?["pantryCorrection"] ?? "Searched for “{to}” instead of “{from}”").replaceAll("{from}", from).replaceAll("{to}", to);
  String pantryStaples(String list) => (_localizedValues[locale.languageCode]?["pantryStaples"] ?? "You probably have: {list}").replaceAll("{list}", list);
  String get pantryTipTitle => _localizedValues[locale.languageCode]?["pantryTipTitle"] ?? "Type what you have";
  String get pantryTipDescription => _localizedValues[locale.languageCode]?["pantryTipDescription"] ?? "Type an ingredient and tap +. Adding several? Separate them with commas: onion, tomato";
  String get searchByName => _localizedValues[locale.languageCode]?["searchByName"] ?? "By name";
  String get searchByIngredients => _localizedValues[locale.languageCode]?["searchByIngredients"] ?? "By ingredients";
  String get searchNameHint => _localizedValues[locale.languageCode]?["searchNameHint"] ?? "e.g. khachapuri, satsivi";
  String get searchNoticeTitle => _localizedValues[locale.languageCode]?["searchNoticeTitle"] ?? "Do you have these at home?";
  String get searchNoticeDescription => _localizedValues[locale.languageCode]?["searchNoticeDescription"] ?? "We'll show you what you can cook and what's missing.";
  String get searchNoticeAction => _localizedValues[locale.languageCode]?["searchNoticeAction"] ?? "Search by ingredients";
  String get pantryYouHave => _localizedValues[locale.languageCode]?["pantryYouHave"] ?? "You have";
  String get pantryChange => _localizedValues[locale.languageCode]?["pantryChange"] ?? "Change";
  String get pantryGuideTitle => _localizedValues[locale.languageCode]?["pantryGuideTitle"] ?? "What do you have at home?";
  String get pantrySeparated => _localizedValues[locale.languageCode]?["pantrySeparated"] ?? "We searched for each ingredient separately";
  String get pantrySeeRecipe => _localizedValues[locale.languageCode]?["pantrySeeRecipe"] ?? "See recipe";
  String pantryUnmatched(String entry) => (_localizedValues[locale.languageCode]?["pantryUnmatched"] ?? "No recipe uses “{entry}” as an ingredient.").replaceAll("{entry}", entry);
  String pantryUnmatchedDish(String entry) => (_localizedValues[locale.languageCode]?["pantryUnmatchedDish"] ?? "No recipe uses “{entry}” as an ingredient, but we have a recipe with that name.").replaceAll("{entry}", entry);

  /// Common ingredients to tap instead of typing, comma-separated in the map.
  List<String> get pantryQuickPicks => (_localizedValues[locale.languageCode]?["pantryQuickPicks"] ?? "eggs,cheese,flour,potatoes,onion,tomatoes,butter,milk,chicken,garlic,rice,mushrooms").split(",");

  static const Map<String, Map<String, String>> _localizedValues = {
    "en": {
      "appTitle": "Yummy",
      "login": "Login",
      "signUp": "Sign up",
      "email": "Email",
      "emailHint": "Enter your email",
      "password": "Password",
      "passwordHint": "Enter your password",
      "createAccount": "Create account",
      "createYourAccount": "Create your account",
      "alreadyHaveAccount": "Already have an account?",
      "username": "Username",
      "displayName": "Display name (optional)",
      "passwordMin": "Password (min 8, A-Z, a-z, 0-9)",
      "continueWithGoogle": "Continue with Google",
      "orContinue": "or continue",
      "rememberMe": "Remember me",
      "forgotPassword": "Forgot password?",
      "forgotPasswordComingSoon": "Forgot password feature coming soon!",
      "dontHaveAccount": "Don't have an account?",
      "googleSignInFailed": "Google Sign-In failed. Please try again.",
      "showPassword": "Show password",
      "hidePassword": "Hide password",
      "appTagline": "What are you cooking this evening?",
      "home": "Home",
      "createRecipe": "Create recipe",
      "notifications": "Notifications",
      "markAllRead": "Mark all read",
      "allNotifications": "All notifications",
      "unreadOnly": "Unread only",
      "clearAllNotifications": "Clear all notifications",
      "notificationDeleted": "Notification deleted",
      "clearAllNotificationsTitle": "Clear all notifications?",
      "clearAllNotificationsMessage": "Are you sure you want to delete all notifications? This action cannot be undone.",
      "notificationsCleared": "Cleared {count} notification(s)",
      "notificationFollowed": "{name} started following you",
      "notificationLiked": "{name} liked your recipe",
      "notificationLikedRecipe": "{name} liked \"{recipe}\"",
      "notificationCommented": "{name} commented on your recipe",
      "notificationCommentedRecipe": "{name} commented on \"{recipe}\"",
      "notificationBookmarked": "{name} bookmarked your recipe",
      "notificationBookmarkedRecipe": "{name} bookmarked \"{recipe}\"",
      "notificationPostedRecipe": "{name} posted \"{recipe}\"",
      "notificationSharedRecipe": "{name} shared \"{recipe}\" with you",
      "notificationSharedShoppingList": "{name} shared a shopping list with you",
      "search": "Search",
      "logout": "Logout",
      "logoutConfirmation": "Are you sure you want to log out?",
      "recent": "Recent",
      "top": "Top",
      "sortBy": "Sort by",
      "retry": "Retry",
      "cancel": "Cancel",
      "delete": "Delete",
      "add": "Add",
      "save": "Save",
      "apply": "Apply",
      "clearAll": "Clear all",
      "applyFilters": "Apply filters",
      "feedSortDiscovery": "Discovery",
      "feedTabForYou": "For you",
      "sortSheetTitle": "Sort",
      "periodSheetTitle": "Period",
      "sortDiscoveryDesc": "Recipes you haven't seen yet",
      "sortRecentDesc": "Most recently added",
      "sortTopDesc": "Most liked recipes",
      "followingRecentDesc": "New recipes from people you follow",
      "followingTopDesc": "Their most liked recipes",
      "streakKeepGoing": "Keep your streak going today",
      "streakDoneToday": "You cooked today. See you tomorrow!",
      "streakStartTitle": "Start a streak",
      "streakStartBody": "Cook a recipe and tap “Made it!”. Your streak counts how many days in a row you cook.",
      "streakCardTitle": "{n}-day streak",
      "myRecipes": "My recipes",
      "feedDiscoveryEmptyTitle": "You're all caught up!",
      "feedDiscoveryEmptySubtitle": "You've seen all recipes. Check back soon for new ones.",
      "seeRecipesFromEveryone": "See recipes from everyone",
      "following": "Following",
      "seeRecipesFromPeopleYouFollow": "See recipes from people you follow",
      "popular": "Popular",
      "mostPopularRecipes": "Most popular recipes",
      "trending": "Trending",
      "trendingNow": "Trending now",
      "savedRecipes": "Saved recipes",
      "viewYourBookmarkedRecipes": "View your bookmarked recipes",
      "analyticsStatistics": "Analytics statistics",
      "viewTrackingStatistics": "View tracking statistics",
      "profile": "Profile",
      "viewProfile": "View your profile",
      "allTime": "All time",
      "last30Days": "Last 30 days",
      "last7Days": "Last 7 days",
      "timePeriod": "Time period",
      "days": "Days",
      "windowDays": "Window days",
      "oneDay": "1 day",
      "threeDays": "3 days",
      "sevenDays": "7 days",
      "fourteenDays": "14 days",
      "thirtyDays": "30 days",
      "listView": "List view",
      "fullScreenView": "Full screen view",
      "feedViewType": "Feed view",
      "listViewDescription": "Scroll through recipe cards",
      "fullScreenViewDescription": "Immersive full-screen mode",
      "noMoreItems": "No more items",
      "noSavedRecipes": "No saved recipes",
      "startBookmarkingRecipes": "Start bookmarking recipes to save them here",
      "noStatisticsAvailable": "No statistics available",
      "noRecipesFound": "No recipes found",
      "tryDifferentSearch": "Try a different search term",
      "searchShowingResultsFor": "Showing results for “{query}”",
      "searchNoExactMatches": "No exact matches — showing similar recipes",
      "noUsersFound": "No users found",
      "noResultsFound": "No results found",
      "noRecentSearches": "No recent searches",
      "searchHistoryWillAppear": "Your search history will appear here",
      "recentSearches": "Recent searches",
      "users": "Users",
      "recipes": "Recipes",
      "seeAll": "See all",
      "errorLoadingStatistics": "Error loading statistics",
      "noEventDataAvailable": "No event data available",
      "noRecipeDataAvailable": "No recipe data available",
      "noDailyEventDataAvailable": "No daily event data available",
      "noEventsRecorded": "No events recorded",
      "noEventsAvailable": "No events available",
      "trySelectingDifferentFilter": "Try selecting a different filter",
      "errorLoadingEvents": "Error loading events",
      "today": "Today",
      "yesterday": "Yesterday",
      "error": "Error",
      "addAvatar": "Add avatar",
      "updateAvatar": "Update avatar",
      "deleteAvatar": "Delete avatar",
      "areYouSureDeleteAvatar": "Are you sure you want to remove your avatar?",
      "followers": "Followers",
      "followingTitle": "Following",
      "totalLikes": "Total likes",
      "private": "Private",
      "thisUsersFollowersListIsPrivate": "This user's followers list is private",
      "noFollowers": "No followers",
      "thisUserDoesntHaveAnyFollowersYet": "This user doesn't have any followers yet",
      "thisUsersFollowingListIsPrivate": "This user's following list is private",
      "notFollowingAnyone": "Not following anyone",
      "thisUserIsntFollowingAnyoneYet": "This user isn't following anyone yet",
      "privacy": "Privacy",
      "privateFollowers": "Private followers",
      "privateFollowing": "Private following",
      "hideYourFollowersListFromOthers": "Hide your followers list from others",
      "hideYourFollowingListFromOthers": "Hide your following list from others",
      "title": "Title",
      "enterRecipeTitle": "Enter recipe title",
      "description": "Description",
      "describeYourRecipe": "Describe your recipe",
      "cuisine": "Cuisine",
      "cuisineExample": "e.g., Italian, Mexican, Asian",
      "cuisineGeorgian": "Georgian",
      "cuisineItalian": "Italian",
      "cuisineMexican": "Mexican",
      "cuisineChinese": "Chinese",
      "cuisineJapanese": "Japanese",
      "cuisineIndian": "Indian",
      "cuisineThai": "Thai",
      "cuisineFrench": "French",
      "cuisineMediterranean": "Mediterranean",
      "cuisineAmerican": "American",
      "cuisineKorean": "Korean",
      "minTimeMinutes": "Min time (minutes)",
      "maxTimeMinutes": "Max time (minutes)",
      "prepTime": "Prep time",
      "difficulty": "Difficulty",
      "easy": "Easy",
      "medium": "Medium",
      "hard": "Hard",
      "addTag": "Add a tag",
      "tags": "Tags",
      "ingredients": "Ingredients",
      "ingredientUnit": "items",
      "items": "items",
      "cookingTimeMinutes": "Cooking time (minutes)",
      "minuteAbbreviation": "min",
      "servingSize": "Servings",
      "perServing": "per serving",
      "wholeDish": "whole dish",
      "collections": "Collections",
      "allSaved": "All",
      "nSaved": "{count} saved",
      "searchSavedRecipes": "Search saved recipes",
      "searchCollections": "Search collections",
      "noMatches": "No matches",
      "nothingMatches": "Nothing matches \"{query}\"",
      "sortMostLiked": "Most liked",
      "sortAZ": "A–Z",
      "createCollection": "Create collection",
      "collectionName": "Collection name",
      "enterCollectionName": "Enter collection name",
      "renameCollection": "Rename collection",
      "deleteCollection": "Delete collection",
      "deleteCollectionConfirm": "Are you sure you want to delete this collection? Recipes will become regular bookmarks.",
      "collectionCreated": "Collection created",
      "collectionRenamed": "Collection renamed",
      "collectionDeleted": "Collection deleted",
      "addToCollection": "Add to collection",
      "recipeAddedToCollection": "Added to collection",
      "recipeRemovedFromCollection": "Removed from collection",
      "noCollections": "No collections yet",
      "createFirstCollection": "Create your first collection to organize your saved recipes",
      "emptyCollection": "No recipes in this collection",
      "addRecipesToCollection": "To add a recipe, press and hold its bookmark icon, then choose this collection",
      "nRecipesSingular": "{count} recipe",
      "nRecipesPlural": "{count} recipes",
      "nServingsSingular": "{count} serving",
      "nServingsPlural": "{count} servings",
      "createNew": "Create new",
      "create": "Create",
      "removeFromCollection": "Remove from collection",
      "removeRecipeFromCollectionConfirm": "Remove \"{title}\" from this collection? This will fully unbookmark the recipe.",
      "removeBookmark": "Remove bookmark",
      "removeBookmarkConfirm": "Remove \"{title}\" from saved recipes?",
      "bookmarkRemoved": "Removed from saved recipes",
      "movedToCollection": "Moved to collection",
      "regularBookmarks": "Regular bookmarks",
      "movedToBookmarks": "Moved to bookmarks",
      "recipeAlreadyInCollection": "Recipe is already in a collection. It will be moved.",
      "nSelected": "{count} selected",
      "moveToCollection": "Move to collection",
      "removeBookmarks": "Remove bookmarks",
      "removeSelectedBookmarksConfirm": "Remove {count} recipes from saved?",
      "bulkMoveSuccess": "Moved {count} recipes",
      "bulkRemoveSuccess": "Removed {count} recipes",
      "selectAll": "Select all",
      "min": "Min",
      "max": "Max",
      "quantity": "Quantity",
      "quantityExample": "e.g., 2",
      "unit": "Unit",
      "unitExample": "e.g., cups",
      "cupsHint": "cups",
      "ingredient": "Ingredient",
      "ingredientExample": "e.g., flour",
      "instruction": "Instruction",
      "describeThisStep": "Describe this step",
      "images": "Images",
      "cropImage": "Crop image",
      "moveAndResize": "Move and resize",
      "createRecipeTitle": "Create recipe",
      "editRecipe": "Edit recipe",
      "switchToUsers": "Switch to users",
      "switchToRecipes": "Switch to recipes",
      "filters": "Filters",
      "searchUsers": "Search users...",
      "enterIngredient": "e.g. onion, tomato",
      "matchThreshold": "Match threshold:",
      "missing": "Missing",
      "statistics": "Statistics",
      "events": "Events",
      "overallStatistics": "Overall statistics",
      "eventsByType": "Events by type",
      "topRecipesLast30Days": "Top recipes (last 30 days)",
      "dailyEventsLast30Days": "Daily events (last 30 days)",
      "totalEvents": "Total events",
      "uniqueUsers": "Unique users",
      "uniqueRecipes": "Unique recipes",
      "last24Hours": "Last 24 hours",
      "last7DaysStat": "Last 7 days",
      "last30DaysStat": "Last 30 days",
      "total": "Total",
      "eventTimeline": "Event timeline",
      "views": "Views",
      "likes": "Likes",
      "bookmarks": "Bookmarks",
      "comments": "Comments",
      "searches": "Searches",
      "all": "All",
      "user": "User",
      "recipe": "Recipe",
      "eventsText": "events",
      "english": "English",
      "georgian": "Georgian",
      "language": "Language",
      "changeAppLanguage": "Change app language",
      "deleteRecipe": "Delete recipe",
      "areYouSureDeleteRecipe": "Are you sure you want to delete",
      "thisActionCannotBeUndone": "This action cannot be undone.",
      "recipeDeletedSuccessfully": "Recipe deleted successfully",
      "recipeCreatedSuccessfully": "Recipe created successfully",
      "recipeUpdatedSuccessfully": "Recipe updated successfully",
      "likedBy": "Liked by",
      "noLikesYet": "No likes yet",
      "notFound": "Not found",
      "somethingWentWrong": "Something went wrong",
      "steps": "Steps",
      "noStepsYet": "No steps yet. Add one to get started!",
      "noIngredientsYet": "No ingredients yet. Add your first ingredient!",
      "addCoverPhoto": "Add cover photo",
      "changeCoverPhoto": "Change cover photo",
      "removeCoverPhoto": "Remove cover photo",
      "selectCoverPhotoTitle": "Select cover photo",
      "coverPhotoUpdated": "Cover photo updated",
      "coverPhotoRemoved": "Cover photo removed",
      "noRecipesForCover": "Upload a recipe with a photo first",
      "tapToUpload": "Tap to upload",
      "basicInfo": "Basic info",
      "cookingDetails": "Cooking details",
      "saveChanges": "Save changes",
      "publishRecipe": "Publish recipe",
      "settings": "Settings",
      "appPreferences": "App preferences",
      "feedPreferences": "Feed preferences",
      "quickAccess": "Quick access",
      "library": "Library",
      "signOut": "Sign out",
      "signOutConfirmTitle": "Sign out?",
      "signOutConfirmMessage": "Are you sure you want to sign out?",
      "appearance": "Appearance",
      "themeMode": "Theme mode",
      "system": "System",
      "light": "Light",
      "dark": "Dark",
      "account": "Account",
      "about": "About",
      "version": "Version",
      "followSystemTheme": "Follow system theme",
      "lightTheme": "Light theme",
      "darkTheme": "Dark theme",
      "englishLanguage": "English",
      "georgianLanguage": "ქართული",
      "helpAndSupport": "Help & support",
      "termsAndPrivacy": "Terms & Privacy",
      "editProfile": "Edit profile",
      "profileUpdateInfo": "Update your profile information. Changes will be visible to other users.",
      "enterDisplayName": "Enter display name",
      "displayNameTooLong": "Display name must be at most 100 characters",
      "bio": "Bio",
      "enterBio": "Tell us about yourself",
      "bioTooLong": "Bio must be at most 500 characters",
      "saving": "Saving...",
      "discardChanges": "Discard changes?",
      "unsavedChangesMessage": "You have unsaved changes. Are you sure you want to discard them?",
      "discard": "Discard",
      "termsOfService": "Terms of Service",
      "privacyPolicy": "Privacy Policy",
      "termsAcceptanceTitle": "1. Acceptance of Terms",
      "termsAcceptanceContent": "By accessing and using Yummy, you accept and agree to be bound by the terms and provision of this agreement.",
      "termsLicenseTitle": "2. Use license",
      "termsLicenseContent": "Permission is granted to temporarily use Yummy for personal, non-commercial purposes. This license does not include:\n\n• Reselling or sublicensing the service\n• Using the service for any commercial purpose\n• Removing any copyright or proprietary notations",
      "termsAccountsTitle": "3. User accounts",
      "termsAccountsContent": "You are responsible for maintaining the confidentiality of your account credentials. You agree to:\n\n• Provide accurate and complete information\n• Keep your password secure\n• Notify us immediately of any unauthorized use",
      "termsContentTitle": "4. User content",
      "termsContentContent": "You retain ownership of content you post on Yummy. By posting content, you grant us a license to use, modify, and display your content on the platform.",
      "termsProhibitedTitle": "5. Prohibited uses",
      "termsProhibitedContent": "You may not use Yummy to:\n\n• Violate any laws or regulations\n• Infringe on intellectual property rights\n• Post harmful, offensive, or illegal content\n• Spam or harass other users",
      "termsObjectionableTitle": "6. Objectionable content & abusive users",
      "termsObjectionableContent": "Yummy has a zero-tolerance policy for objectionable content and abusive behavior.\n\nObjectionable content includes but is not limited to:\n• Content that is offensive, hateful, or discriminatory\n• Harassment, bullying, or threats directed at any user\n• Sexually explicit or violent material\n• Content that exploits or endangers minors\n• Misinformation or content designed to deceive\n\nAbusive behavior includes:\n• Harassing, threatening, or intimidating other users\n• Repeated unwanted contact after being asked to stop\n• Impersonating other users or public figures\n• Coordinated attacks on individuals or groups\n\nUsers who post objectionable content or engage in abusive behavior will have their content removed and their account suspended or permanently banned. We act on all credible reports promptly.",
      "termsTerminationTitle": "7. Termination",
      "termsTerminationContent": "We reserve the right to terminate or suspend your account at any time for violations of these terms.",
      "termsChangesTitle": "8. Changes to Terms",
      "termsChangesContent": "We reserve the right to modify these terms at any time. Continued use of the service after changes constitutes acceptance of the new terms.",
      "privacyCollectTitle": "1. Information we collect",
      "privacyCollectContent": "We collect information that you provide directly to us, including:\n\n• Account information (username, email, display name)\n• Content you create (recipes, comments, images)\n• Usage data and analytics\n• Device information and identifiers",
      "privacyUseTitle": "2. How we use your information",
      "privacyUseContent": "We use the information we collect to:\n\n• Provide and improve our services\n• Personalize your experience\n• Communicate with you about your account\n• Analyze usage patterns and trends\n• Ensure security and prevent fraud",
      "privacySharingTitle": "3. Information sharing",
      "privacySharingContent": "We do not sell your personal information. We may share your information only:\n\n• With your consent\n• To comply with legal obligations\n• To protect our rights and safety\n• With service providers who assist us (under strict confidentiality agreements)",
      "privacySecurityTitle": "4. Data security",
      "privacySecurityContent": "We implement appropriate technical and organizational measures to protect your personal information. However, no method of transmission over the internet is 100% secure.",
      "privacyRightsTitle": "5. Your rights",
      "privacyRightsContent": "You have the right to:\n\n• Access your personal information\n• Correct inaccurate information\n• Delete your account and data\n• Opt-out of certain data processing\n• Export your data",
      "privacyCookiesTitle": "6. Cookies and tracking",
      "privacyCookiesContent": "We use cookies and similar technologies to enhance your experience, analyze usage, and assist with marketing efforts. You can control cookies through your browser settings.",
      "privacyChildrenTitle": "7. Children's Privacy",
      "privacyChildrenContent": "Yummy is not intended for users under the age of 13. We do not knowingly collect personal information from children under 13.",
      "privacyChangesTitle": "8. Changes to Privacy Policy",
      "privacyChangesContent": "We may update this privacy policy from time to time. We will notify you of any material changes by posting the new policy on this page.",
      "privacyContactTitle": "9. Contact us",
      "privacyContactContent": "If you have questions about this privacy policy, please contact us through the app settings or support channels.",
      "acceptTermsText": "I accept the ",
      "acceptTermsFull": "I have read and accept the Terms & Privacy Policy",
      "viewFullTerms": "View full Terms & Privacy Policy",
      "termsSummary": "Key points: You are responsible for your account, you retain ownership of your content, and you agree not to use the service for prohibited purposes.",
      "privacySummary": "We collect information you provide, usage data, and device information. We use this to provide and improve our services, personalize your experience, and ensure security. We do not sell your personal information.",
      "privacyRightsSummary": "You have the right to access, correct, delete, and export your data. You can opt-out of certain data processing.",
      "verifyEmail": "Verify email",
      "verifyEmailTitle": "Verify your email",
      "verifyEmailMessage": "We've sent a verification code to {email}. Please enter it below to verify your email address.",
      "verificationCode": "Verification code",
      "enterVerificationCode": "Enter the code from your email",
      "verify": "Verify",
      "resendVerificationCode": "Resend code",
      "verificationEmailSent": "Verification email sent!",
      "pleaseEnterVerificationCode": "Please enter the verification code",
      "wrongEmailSignOut": "Wrong email? Sign out",
      "wrongEmailSignOutConfirmTitle": "Sign out?",
      "wrongEmailSignOutConfirmMessage": "You'll be signed out and can register again with the correct email.",
      "yourEmail": "your email",
      "verifyEmailSendPrompt": "We'll send a 6-digit code to {email}.\nTap below when you're ready.",
      "sendVerificationEmail": "Send verification email",
      "checkYourEmail": "Check your email",
      "verifyEmailCodeSent": "We sent a 6-digit code to {email}.\nEnter it below to verify your account.",
      "newVerificationCodeSent": "New code sent to {email}",
      "resetPassword": "Reset password",
      "resetPasswordTitle": "Reset your password",
      "resetPasswordMessage": "Enter your email address and we'll send you a code to reset your password.",
      "resetCodeMessage": "We've sent a 6-digit code to {email}. Enter it below along with your new password.",
      "resetCode": "Reset code",
      "enterResetCode": "Enter reset code",
      "sendResetCode": "Send reset code",
      "resendCode": "Resend code",
      "resetCodeSent": "Reset code sent!",
      "newPassword": "New password",
      "enterNewPassword": "Enter new password",
      "confirmPassword": "Confirm password",
      "enterPasswordAgain": "Enter password again",
      "passwordsDoNotMatch": "Passwords do not match",
      "passwordTooShort": "Password must be at least 8 characters",
      "passwordNeedsUppercase": "Password must contain at least one uppercase letter (A-Z)",
      "passwordNeedsLowercase": "Password must contain at least one lowercase letter (a-z)",
      "passwordNeedsNumber": "Password must contain at least one number (0-9)",
      "passwordNeedsSpecial": "Password must contain at least one special character (e.g. ! @ # ?)",
      "invalidCredentials": "Incorrect email or password.",
      "emailOrUsernameTaken": "This email or username is already taken.",
      "passwordResetSuccess": "Password reset successfully!",
      "pleaseEnterResetCode": "Please enter the reset code",
      "pleaseEnterPassword": "Please enter a password",
      "pleaseEnterEmail": "Please enter your email address",
      "invalidEmail": "Please enter a valid email address",
      "backToLogin": "Back to login",
      "enterEmail": "Enter your email",
      "welcomeToYummy": "Welcome to Yummy!",
      "chooseYourUsername": "Choose your username to complete signup",
      "enterUsername": "Enter username",
      "usernameRequired": "Username is required",
      "usernameTooShort": "Username must be at least 3 characters",
      "usernameTooLong": "Username must be at most 30 characters",
      "usernameInvalidCharacters": "Username can only contain letters, numbers, and underscores",
      "usernameHelper": "3-30 characters, letters, numbers, and underscores only",
      "usernameInfo": "Your username is permanent and cannot be changed later. Choose wisely!",
      "continueButton": "Continue",
      "usernameTaken": "Username is already taken. Please choose another.",
      "sessionExpired": "Session expired. Please sign in again.",
      "completeYourProfile": "Complete your profile to get started",
      "profileSetupInfo": "Your username is permanent and cannot be changed. Display name and bio can be updated anytime from your profile.",
      "shoppingList": "Shopping list",
      "syncing": "Syncing…",
      "updateAvailableTitle": "Update available",
      "updateAvailableMessage": "Version {version} is available. Please update the app to continue.",
      "updateNow": "Update",
      "manageYourShoppingList": "Manage your shopping list",
      "emptyShoppingList": "Shopping list is empty",
      "emptyShoppingListMessage": "Add ingredients from recipes to create your shopping list",
      "totalItems": "Total items",
      "checked": "Checked",
      "remaining": "Remaining",
      "clearChecked": "Clear",
      "shoppingItemsCount": "{checked}/{total} items",
      "clearCheckedItems": "Clear checked items?",
      "clearCheckedItemsMessage": "This will remove all checked items from your shopping list.",
      "clearAllItems": "Clear all items?",
      "clearAllItemsMessage": "This will remove all items from your shopping list. This action cannot be undone.",
      "clear": "Clear",
      "removeRecipeItems": "Remove recipe items?",
      "removeRecipeItemsMessage": "Remove all items from {recipe}?",
      "remove": "Remove",
      "checkAll": "Check all",
      "uncheckAll": "Uncheck all",
      "removeRecipe": "Remove recipe",
      "addToShoppingList": "Add to list",
      "nItemsAddedToList": "{n} items added to shopping list",
      "view": "View",
      "dismiss": "Dismiss",
      "unableToConnect": "Unable to connect to the server. Please check your internet connection and try again.",
      "requestTimedOut": "Request timed out. Please try again.",
      "connectionInterrupted": "Connection was interrupted. Please try again.",
      "uploadCancelled": "Upload was cancelled. Please try again.",
      "needToLogIn": "You need to log in to perform this action.",
      "noPermission": "You don't have permission to perform this action.",
      "itemNotFound": "The requested item could not be found.",
      "invalidInput": "Invalid input. Please check your data and try again.",
      "invalidRequest": "Invalid request. Please check your input and try again.",
      "actionConflict": "This action conflicts with the current state. Please refresh and try again.",
      "fileTooLarge": "The file is too large. Please use a smaller file.",
      "invalidData": "Invalid data provided. Please check your input.",
      "tooManyRequests": "Too many requests. Please wait a moment and try again.",
      "serverError": "Server error. Please try again later.",
      "errorOccurred": "An error occurred. Please try again.",
      "minTimeCannotBeGreater": "Minimum time cannot be greater than maximum time",
      "minCookingTimeCannotBeGreater": "Minimum cooking time cannot be greater than maximum time",
      "minCookingTimeMustBeValidNumber": "Minimum cooking time must be a valid number",
      "maxCookingTimeMustBeValidNumber": "Maximum cooking time must be a valid number",
      "pleaseAddAtLeastOneIngredient": "Please add at least one ingredient",
      "pleaseAddAtLeastOneStep": "Please add at least one step",
      "ingredientNameRequired": "Ingredient {index}: name is required",
      "stepInstructionRequired": "Step {index}: instruction is required",
      "pleaseFillInRequiredFields": "Please fix the following:",
      "recipeTitleRequired": "Recipe title is required",
      "helpWelcomeTitle": "Welcome to Help & support",
      "helpWelcomeMessage": "I'm a solo developer working on Yummy. While I don't have a dedicated support team, I'm here to help! Please check the FAQs below first, and if you still need assistance, feel free to reach out.",
      "faq": "Frequently asked questions",
      "faqHowToCreateRecipe": "How do I create a recipe?",
      "faqHowToCreateRecipeAnswer": "Tap the '+' button in the navigation bar. Fill in the recipe details including title, description, ingredients, steps, and images, then save.",
      "faqHowToSaveRecipe": "How do I save a recipe?",
      "faqHowToSaveRecipeAnswer": "Tap the bookmark icon on a recipe. Your saved recipes are on your profile, under 'Saved recipes'. To put a recipe in a collection, press and hold the bookmark icon.",
      "faqHowToSearch": "How do I search for recipes?",
      "faqHowToSearchAnswer": "Use the search icon in the navigation bar. You can search by recipe name, ingredients, or cuisine type. Use filters to narrow down your search results.",
      "faqPantry": "How do I find recipes for what I have at home?",
      "faqPantryAnswer": "Open Search and choose 'By ingredients'. Enter what you have and you'll see the recipes that match best. The percentage is how much of a recipe you already have: 50% means 3 of 6 ingredients. What's missing is in red. Salt, water and oil don't count.",
      "faqCookingMode": "How do I cook a recipe step by step?",
      "faqCookingModeAnswer": "Tap 'Start cooking' on a recipe. You'll see one step at a time and the screen stays on. On some Android phones you can also wave your hand over the top of the phone to go to the next step. Tap the hand icon to turn that on or off.",
      "faqCalories": "Are the calories for the whole dish or one serving?",
      "faqCaloriesAnswer": "If the recipe says how many servings it makes, the calories are for one serving. If not, they are for the whole dish. The label next to the number tells you which. Calories are an estimate based on the ingredients and their amounts.",
      "faqShoppingList": "How does the shopping list work?",
      "faqShoppingListAnswer": "On a recipe, tick what you already have, then tap 'Add to shopping list' above the ingredients. Only the rest is added. Your list is on your profile, and you can also add things to it yourself under 'Manual'.",
      "faqHowToFollowUser": "How do I follow other users?",
      "faqHowToFollowUserAnswer": "Visit a user's profile and tap the 'Follow' button. You'll see their recipes in your 'Following' feed.",
      "faqAccountIssues": "I'm having trouble with my account. What should I do?",
      "faqAccountIssuesAnswer": "Try logging out and logging back in. If you've forgotten your password, use the password reset option on the login screen. If issues persist, contact us using the information below.",
      "faqAppNotWorking": "The app isn't working properly. What can I do?",
      "faqAppNotWorkingAnswer": "First, try closing and reopening the app. If that doesn't help, try restarting your device. Make sure you have a stable internet connection. If the problem continues, please report it using the bug reporting section below.",
      "reportIssues": "Report issues & bugs",
      "reportIssuesInstructions": "When reporting a bug or issue, please include:",
      "reportIssuesAppVersion": "App version (shown below)",
      "reportIssuesDeviceInfo": "Your device type and OS version",
      "reportIssuesStepsToReproduce": "Steps to reproduce the issue",
      "reportIssuesScreenshots": "Screenshots if possible",
      "reportIssuesExpectedBehavior": "What you expected to happen",
      "reportIssuesNote": "Note: As a solo developer, I may not be able to respond immediately, but I review all reports and work on fixes in order of priority.",
      "contactUs": "Contact us",
      "contactEmail": "Email support",
      "copyEmailAddress": "Copy email address",
      "copyEmailAddressSubtitle": "Copy the support email to your clipboard",
      "emailCopiedToClipboard": "Email address copied to clipboard",
      "appInformation": "App information",
      "appDescription": "Your personal recipe collection and sharing platform",
      "versionCopiedToClipboard": "Version copied to clipboard",
      "tourWelcomeTitle": "Welcome to Yummy!",
      "tourPickIngredients": "What do you have at home? Pick at least four and we'll show you what you can cook.",
      "tourPickMore": "Pick {n} more for better matches",
      "tourShowRecipes": "Show recipes",
      "tourClosest": "These are the closest to what you have",
      "tourMatchTitle": "{percent}%: you have {have} of {total} ingredients",
      "tourMatchMissing": "What's missing is in red.",
      "tourMatchMore": "Tap “Change” and add what else you have for better matches.",
      "tourAnythingElse": "Have anything else?",
      "tourAddMore": "Tap “Change” and add it. Adding several? Separate them with commas: onion, tomato",
      "tourDoneTitle": "You're all set",
      "tourDoneDescription": "You can always search by ingredients here.",
      "howYummyWorks": "How Yummy works",
      "gotIt": "Got it",
      "attPermissionTitle": "Personalized experience",
      "attPermissionSubtitle": "Yummy uses ads to keep the app free. Allowing tracking helps us show you ads that are actually relevant to you.",
      "attPermissionBenefit1": "Fewer irrelevant ads",
      "attPermissionBenefit1Description": "See ads that match your interests instead of random ones",
      "attPermissionBenefit2": "Better overall experience",
      "attPermissionBenefit2Description": "Help keep the app free and support a better in-app experience",
      "attPermissionNote": "Your data is never sold. This only improves your in-app experience.",
      "attPermissionAllow": "Continue",
      "attPermissionSkip": "No thanks",
      "attPermissionTapAllow": "Tap \"Allow\"",
      "commentPostedSuccessfully": "Comment posted successfully",
      "skip": "Skip",
      "tapToAdd": "Tap to add",
      "monthJanuary": "January",
      "monthFebruary": "February",
      "monthMarch": "March",
      "monthApril": "April",
      "monthMay": "May",
      "monthJune": "June",
      "monthJuly": "July",
      "monthAugust": "August",
      "monthSeptember": "September",
      "monthOctober": "October",
      "monthNovember": "November",
      "monthDecember": "December",
      "monthJan": "Jan",
      "monthFeb": "Feb",
      "monthMar": "Mar",
      "monthApr": "Apr",
      "monthMayShort": "May",
      "monthJun": "Jun",
      "monthJul": "Jul",
      "monthAug": "Aug",
      "monthSep": "Sep",
      "monthOct": "Oct",
      "monthNov": "Nov",
      "monthDec": "Dec",
      "timeJustNow": "Just now",
      "timeMinutesAgo": "m ago",
      "timeHoursAgo": "h ago",
      "timeDaysAgo": "d ago",
      "timeWeeksAgo": "w ago",
      "share": "Share",
      "shareRecipe": "Share recipe",
      "shareShoppingList": "Share shopping list",
      "manageSharing": "Manage sharing",
      "sharedWith": "Shared with",
      "sharedWithNPeopleSingular": "Shared with {count} person",
      "sharedWithNPeoplePlural": "Shared with {count} people",
      "sharedBy": "Shared by",
      "unshare": "Unshare",
      "selectFollowers": "Select followers to share with",
      "searchFollowers": "Search followers",
      "noFollowersToShareWith": "No followers to share with",
      "alreadyShared": "Already shared",
      "shareWithPeople": "Share with",
      "shareWithNPeopleSingular": "Share with {count} person",
      "shareWithNPeoplePlural": "Share with {count} people",
      "shareType": "Share type",
      "readOnly": "Read-only",
      "collaborative": "Collaborative",
      "readOnlyDescription": "Others can view but not edit",
      "collaborativeDescription": "Others can check/uncheck items",
      "sharedRecipes": "Shared recipes",
      "likedRecipes": "Liked recipes",
      "sharedShoppingLists": "Shared shopping lists",
      "recipesSharedWithYou": "Recipes shared with you",
      "listsSharedWithYou": "Shopping lists shared with you",
      "noSharedRecipes": "No recipes shared with you yet",
      "noSharedShoppingLists": "No shopping lists shared with you yet",
      "recipeSharedSuccess": "Recipe shared successfully!",
      "shoppingListSharedSuccess": "Shopping list shared successfully!",
      "unshareConfirmation": "Access removed",
      "viewSharedWith": "View who can access",
      "shoppingListOf": "Shopping list of",
      "notSharedWithAnyone": "Not shared with anyone",
      "removeAccess": "Remove access",
      "removeAccessConfirm": "Are you sure you want to remove access for this user?",
      "viewOnlyList": "View-only list",
      "collaborativeList": "Collaborative list",
      "cannotModifyReadOnly": "This list is view-only. You cannot modify items.",
      "canCheckItemsCollaborative": "You can check/uncheck items to help manage this list.",
      "selectRecipesToShare": "Select recipes to share",
      "selectRecipesDescription": "Choose which recipe ingredients to share with your followers",
      "noRecipesInShoppingList": "No recipes in shopping list",
      "selectRecipes": "Select recipes",
      "shareSelectedRecipes": "Share selected recipes",
      "removeSharedRecipe": "Remove shared recipe",
      "removeSharedRecipeConfirm": "Remove this recipe from your shared recipes? This won't affect the original recipe.",
      "sharedRecipeRemoved": "Recipe removed from your shared list",
      "removeSharedList": "Remove shared list",
      "removeSharedListConfirm": "Remove this shopping list from your shared lists? This won't affect the owner's list.",

      // Reporting
      "report": "Report",
      "reportRecipe": "Report recipe",
      "reportComment": "Report comment",
      "reportUser": "Report user",
      "reportContent": "Report content",
      "reportReason": "Report reason",
      "whyReporting": "Why are you reporting this?",
      "selectReportReason": "Select a reason",
      "reportReasonSpam": "Spam or misleading content",
      "reportReasonInappropriate": "Inappropriate or offensive content",
      "reportReasonHarassment": "Harassment or bullying",
      "reportReasonCopyright": "Copyright violation",
      "reportReasonMisinformation": "Misinformation or harmful advice",
      "reportReasonOther": "Other",
      "reportAdditionalDetails": "Additional details (optional)",
      "reportAdditionalDetailsHint": "Provide more context if needed",
      "reportSubmit": "Submit report",
      "reportSubmitting": "Submitting...",
      "reportSuccess": "Report submitted successfully",
      "reportSuccessMessage": "Thank you for your report. We'll review it as soon as possible.",
      "reportFailed": "Failed to submit report",
      "reportContentNotFound": "Content not found",
      "reportLoginRequired": "Please log in to report content",

      // Ban / Account restrictions
      "accountPermanentlyBanned": "Account permanently suspended",
      "accountPermanentlyBannedMessage": "Your account has been permanently suspended due to repeated violations of our community guidelines.",
      "accountSoftBanned": "Account temporarily suspended",
      "accountSoftBannedUntil": "Your account is suspended until {date}. You can browse but cannot post or comment.",
      "cannotPostWhileBanned": "You cannot post while your account is suspended",
      "cannotCommentWhileBanned": "You cannot comment while your account is suspended",
      "violationWarning2": "Warning: 1 more violation will result in a 7-day suspension",
      "violationWarning5": "Warning: 1 more violation will result in a permanent ban",
      "ok": "OK",
      "reportPleaseSelectReason": "Please select a reason for reporting",
      "reportConfirmTitle": "Submit report?",
      "reportConfirmMessage": "Are you sure you want to report this content? This action helps keep our community safe.",
      "flaggedContent": "Flagged content",
      "flaggedContentMessage": "This content has been flagged by multiple users",
      "showAnyway": "Show anyway",

      // Recipe Categories
      "categories": "Categories",
      "allCategories": "All",
      "categoryBreakfast": "Breakfast",
      "categoryLunch": "Lunch",
      "categoryDinner": "Dinner",
      "categoryDessert": "Dessert",
      "categorySnack": "Snack",
      "categoryAppetizer": "Appetizer",
      "categorySoup": "Soup",
      "categorySalad": "Salad",
      "categoryDrinks": "Drinks",
      "categoryQuickMeals": "Quick meals",
      "categoryHealthy": "Healthy",

      // Dietary Preferences
      "dietaryPreferences": "Dietary",
      "dietaryVegan": "Vegan",
      "dietaryVegetarian": "Vegetarian",
      "dietaryGlutenFree": "Gluten-free",
      "dietaryDairyFree": "Dairy-free",
      "dietaryKeto": "Keto",
      "dietaryLowCarb": "Low carb",
      "dietaryHighProtein": "High protein",
      "dietarySugarFree": "Sugar-free",
      "dietaryNutFree": "Nut-free",
      "dietaryPaleo": "Paleo",

      // Comments Screen
      "deleteCommentTitle": "Delete comment?",
      "deleteCommentMessage": "This will also delete all replies to this comment.",
      "youLabel": "You",
      "replyAction": "Reply",
      "hideReplies": "Hide",
      "noCommentsYet": "No comments yet",
      "beFirstToComment": "Be the first to share your thoughts!",
      "couldntLoadComments": "Couldn't load comments",
      "replyingTo": "Replying to ",
      "writeAReply": "Write a reply...",
      "shareYourThoughts": "Share your thoughts...",
      "postComment": "Post comment",
      "logInToComment": "Log in to comment",
      "commentCountSingular": "{count} comment",
      "commentCountPlural": "{count} comments",
      "replyCountSingular": "{count} reply",
      "replyCountPlural": "{count} replies",
      "showMoreRepliesSingular": "Show {count} more reply",
      "showMoreRepliesPlural": "Show {count} more replies",

      // Follow/unfollow
      "follow": "Follow",
      "followingUser": "Following",
      "nowFollowingUser": "Now following {username}",
      "unfollowedUser": "Unfollowed {username}",

      // Login required
      "logInToViewProfiles": "Log in to view profiles",

      // Email verification gate
      "emailGateTitle": "Verify your email first",
      "emailGateMessage": "To continue, please verify your email address ({email}).",
      "emailGateButton": "Verify email",

      // Push notification prompt
      "pushPromptTitle": "New Georgian recipes",
      "pushPromptDescription": "Enable notifications and never miss new Georgian dishes.",
      "pushPromptAllow": "Enable notifications",

      // Privacy
      "followersListPrivate": "This user's followers list is private",
      "followingListPrivate": "This user's following list is private",

      // Expandable text
      "showMore": "more",
      "showLess": "less",
      "nMore": "+{count} more",

      // Verification
      "verificationCodeMustBe6Digits": "Verification code must be exactly 6 digits",
      "resetCodeMustBe6Digits": "Reset code must be exactly 6 digits",

      // Pantry / ingredients
      "addAtLeastOneIngredient": "Please add at least one ingredient",

      // Sharing
      "recipeNotSharedWithAnyone": "This recipe is not shared with anyone",

      // Success messages
      "allNotificationsMarkedAsRead": "All notifications marked as read",
      "profileUpdatedSuccessfully": "Profile updated successfully",
      "avatarUpdatedSuccessfully": "Avatar updated successfully",
      "avatarRemovedSuccessfully": "Avatar removed successfully",
      "privacySettingsUpdated": "Privacy settings updated",

      // Notification empty states
      "noUnreadNotifications": "No unread notifications",
      "noNotifications": "No notifications",
      "allCaughtUp": "You're all caught up!",
      "notificationsEmptyDescription": "You'll see notifications here when someone interacts with your content",

      // Profile empty states
      "noRecipesYet": "No recipes yet",
      "createYourFirstRecipe": "Create your first recipe!",
      "userNoRecipesYet": "This user hasn't created any recipes yet",
      "recipeCount": "{count} recipes",
      "noLikedRecipesYet": "No liked recipes yet",
      "likedRecipesEmptyDescription": "Recipes you like will appear here",
      "select": "Select",
      "moreOptions": "More options",
      "userNotFound": "User not found",

      // Profile tabs

      // Follower search
      "noFollowersFound": "No followers found",

      // Recipe Draft
      "draftFound": "Draft found",
      "draftFoundMessage": "You have an unsaved recipe draft. Would you like to continue editing it?",
      "continueDraft": "Continue draft",
      "startFresh": "Start fresh",

      // Create / edit recipe
      "optional": "Optional",
      "draftSaved": "Draft saved",
      "sectionPhotos": "Photos",
      "sectionBasics": "Basics",
      "sectionDetails": "Details",
      "sectionMethod": "Method",
      "addPhotos": "Add photos",
      "coverPhotoHint": "The first photo will be the cover",
      "coverBadge": "Cover",
      "nPhotos": "{n} photos",
      "removePhoto": "Remove photo",
      "photoCount": "{count} / {max}",
      "cropPhoto": "Crop",
      "photoRemoved": "Photo removed",
      "undo": "Undo",
      "shoppingManualTab": "Manual",
      "byRecipe": "By recipe",
      "byIngredient": "By ingredient",
      "asAdded": "As added",
      "manualItemHint": "Add an item, e.g. milk",
      "noUnit": "No unit",
      "manualEmptyTitle": "No items yet",
      "manualEmptyBody": "Add things that aren't in a recipe, like milk or bread.",
      "removeMergedItems": "Remove {name} ({n} items)?",
      "exploreRecipes": "Explore recipes",
      "findPeople": "Find people",
      "clearFilters": "Clear filters",
      "addAnItem": "Add an item",
      "startCooking": "Start cooking",
      "stepNOfM": "Step {n} of {m}",
      "nextStep": "Next",
      "previousStep": "Back",
      "finishCooking": "Finish",
      "cookingDoneTitle": "Done!",
      "cookingDoneBody": "Mark it as cooked. Your streak counts how many days in a row you cook.",
      "handWaveOnTooltip": "Hand wave: on",
      "handWaveOffTooltip": "Hand wave: off",
      "handWaveTurnedOff": "Hand wave turned off",
      "handWaveHint": "Wave over the top of the phone for the next step. To go back, cover it with your hand for a second.",
      "turnOff": "Turn off",
      "addIngredientsToShoppingList": "Add to shopping list",
      "tickWhatYouHave": "Tick what you already have",
      "addNItems": "Add {n} items",
      "deselectAll": "Deselect all",
      "photosReorderHint": "Tap a photo to crop it. To reorder, press and hold a photo for 1–2 seconds and drag it where you want.",
      "photosDropHint": "Drop it where you want it · first place is the cover",
      "photosSkippedLimit": "{n} photos weren't added — max {max}",
      "photosSkippedTooLarge": "{n} photos were too large and were skipped",
      "processingPhotos": "Processing photos…",
      "moveEarlier": "Move earlier",
      "moveLater": "Move later",
      "makeCover": "Make cover",
      "photoLabel": "Photo {n}",
      "titleHint": "e.g. Adjarian khachapuri",
      "descriptionHint": "What makes this dish special?",
      "cookingTime": "Cooking time",
      "minutesShort": "min",
      "minHint": "min",
      "maxHint": "max",
      "increaseValue": "Increase {field}",
      "decreaseValue": "Decrease {field}",
      "addTagChip": "Tag",
      "tagsHint": "Category, diet or your own",
      "tagSearchHint": "Search or add your own",
      "tagCategory": "Category",
      "customTags": "Your own",
      "tagsDone": "Done · {n}",
      "removeTag": "Remove {tag}",
      "addIngredient": "Add ingredient",
      "nIngredients": "{n} ingredients",
      "amountHint": "Qty",
      "otherUnit": "Other",
      "addStep": "Add step",
      "nSteps": "{n} steps",
      "dragToReorder": "Drag to reorder",
      "requiredProgress": "{done} / {total} required",
      "readyToPublish": "Ready to publish",
      "preview": "Preview",
      "previewSubtitle": "This is how others will see it",
      "publish": "Publish",
      "edit": "Edit",
      // Nutrition
      "nutritionFacts": "Nutrition facts",
      "calories": "Calories",
      "protein": "Protein",
      "fat": "Fat",
      "carbs": "Carbs",
      "sugar": "Sugar",
      "kcal": "kcal",
      "gram": "g",
      "nutritionPartialNote": "Based on {matched}/{total} ingredients",
      "nutritionUnavailable": "Nutrition data unavailable",
      "nutritionNotFound": "Data not available",
      "nutritionNotFoundTooltip": "We were not able to find the nutrition values for this ingredient in the USDA database",
      "nutritionNoAmount": "The recipe doesn't give an exact amount",
      "perIngredient": "Per ingredient",

      // Delete account
      "deleteAccount": "Delete account",
      "deleteAccountWarning": "This will permanently delete your account and all your data. This action cannot be undone.",
      "deleteAccountConfirmTitle": "Are you sure?",
      "deleteAccountTypeDelete": "Type \"DELETE\" to confirm",
      "accountDeletedSuccessfully": "Account deleted successfully",

      // Block / unblock
      "blockUser": "Block user",
      "unblockUser": "Unblock user",
      "blockUserConfirm": "Are you sure you want to block @{username}?",
      "userBlocked": "User blocked",
      "userUnblocked": "User unblocked",

      // Cook streak
      "madeIt": "Made it! 🔥",
      "streakFirstDay": "Streak started!",
      "streakNDays": "{n}-day streak!",
      "streakRecord": "New record! 🏆",
      "streakClose": "Close",
      "alreadyCookedToday": "Cooked today ✓",

      // Guest mode / account prompts
      "authPromptTitleSave": "Create an account to save recipes",
      "authPromptTitleLike": "Create an account to like recipes",
      "authPromptTitleCook": "Create an account to track what you cook",
      "authPromptTitleCollections": "Create an account to organize collections",
      "authPromptTitleShoppingList": "Create an account to use the shopping list",
      "authPromptTitleShare": "Create an account to share recipes",
      "authPromptTitleReport": "Create an account to report content",
      "authPromptTitleBlock": "Create an account to block users",
      "authPromptTitleNotifications": "Create an account to get notifications",
      "authPromptTitleFollowing": "Create an account to see recipes from people you follow",
      "authPromptTitleComment": "Create an account to comment",
      "authPromptTitleFollow": "Create an account to follow cooks",
      "authPromptTitleCreate": "Create an account to share your recipes",
      "authPromptTitleGeneric": "Sign up or log in",
      "authPromptBody": "It's free and takes a few seconds.",
      "authPromptVerifyNote": "We'll email you a 6-digit code to confirm your address.",
      "authPromptSignUpEmail": "Sign up with email",
      "authPromptLogIn": "I already have an account",
      "notNow": "Not now",
      "welcomeBackTitle": "Welcome back!",
      "welcomeBackBody": "Your session ended. Log in again to see your saved recipes.",
      "guestDrawerTitle": "Join Yummy",
      "guestDrawerBody": "Save recipes, follow cooks and share your own.",
      "guestSignUpOrLogIn": "Sign up or log in",
      "guestNotificationsTitle": "Stay in the loop",
      "guestNotificationsBody": "Create an account to get notified when people like and comment on your recipes.",

      // Pantry search notices
      "pantryRelaxedNotice": "No recipe reaches {n}% — showing the closest matches",
      "pantryCorrection": "Searched for “{to}” instead of “{from}”",
      "pantryStaples": "You probably have: {list}",
      "pantryTipTitle": "Type what you have",
      "pantryTipDescription": "Type an ingredient and tap +. Adding several? Separate them with commas: onion, tomato",
      "searchByName": "By name",
      "searchByIngredients": "By ingredients",
      "searchNameHint": "e.g. khachapuri, satsivi",
      "searchNoticeTitle": "Do you have these at home?",
      "searchNoticeDescription": "We'll show you what you can cook and what's missing.",
      "searchNoticeAction": "Search by ingredients",
      "pantryYouHave": "You have",
      "pantryChange": "Change",
      "pantryGuideTitle": "What do you have at home?",
      "pantrySeparated": "We searched for each ingredient separately",
      "pantrySeeRecipe": "See recipe",
      "pantryUnmatched": "No recipe uses “{entry}” as an ingredient.",
      "pantryUnmatchedDish": "No recipe uses “{entry}” as an ingredient, but we have a recipe with that name.",
      "pantryQuickPicks": "eggs,cheese,flour,potatoes,onion,tomatoes,butter,milk,chicken,garlic,rice,mushrooms",
    },
    "ka": {
      "appTitle": "Yummy",
      "login": "შესვლა",
      "signUp": "რეგისტრაცია",
      "email": "ელფოსტა",
      "emailHint": "შეიყვანე შენი ელფოსტა",
      "password": "პაროლი",
      "passwordHint": "შეიყვანე შენი პაროლი",
      "createAccount": "ანგარიშის შექმნა",
      "createYourAccount": "შექმენი ანგარიში",
      "alreadyHaveAccount": "უკვე გაქვს ანგარიში?",
      "username": "მომხმარებლის სახელი",
      "displayName": "როგორ გინდა, რომ შენი სახელი გამოჩნდეს? (არასავალდებულო)",
      "passwordMin": "პაროლი (მინ. 8, A-Z, a-z, 0-9)",
      "continueWithGoogle": "გაგრძელება Google-ით",
      "orContinue": "ან გაგრძელება",
      "rememberMe": "დამახსოვრება",
      "forgotPassword": "დაგავიწყდა პაროლი?",
      "forgotPasswordComingSoon": "პაროლის აღდგენის ფუნქცია მალე გამოჩნდება!",
      "dontHaveAccount": "არ გაქვს ანგარიში?",
      "googleSignInFailed": "Google-ით შესვლა ვერ მოხერხდა. სცადე თავიდან.",
      "showPassword": "პაროლის ჩვენება",
      "hidePassword": "პაროლის დამალვა",
      "appTagline": "ამ საღამოს რას ამზადებ?",
      "home": "მთავარი",
      "createRecipe": "რეცეპტის შექმნა",
      "notifications": "შეტყობინებები",
      "markAllRead": "ყველას წაკითხულად მონიშვნა",
      "allNotifications": "ყველა შეტყობინება",
      "unreadOnly": "მხოლოდ წაუკითხავი",
      "clearAllNotifications": "ყველა შეტყობინების წაშლა",
      "notificationDeleted": "შეტყობინება წაშლილია",
      "clearAllNotificationsTitle": "ყველა შეტყობინების წაშლა?",
      "clearAllNotificationsMessage": "დარწმუნებული ხარ, რომ გინდა ყველა შეტყობინების წაშლა? ამ მოქმედებას ვერ გააუქმებ.",
      "notificationsCleared": "წაშლილია {count} შეტყობინება",
      "notificationFollowed": "{name}-მა გამოგიწერა",
      "notificationLiked": "{name}-მა მოიწონა შენი რეცეპტი",
      "notificationLikedRecipe": "{name}-მა მოიწონა \"{recipe}\"",
      "notificationCommented": "{name}-მა დაგიტოვა კომენტარი შენს რეცეპტზე",
      "notificationCommentedRecipe": "{name}-მა დაგიტოვა კომენტარი \"{recipe}\"-ზე",
      "notificationBookmarked": "{name}-მა შეინახა შენი რეცეპტი",
      "notificationBookmarkedRecipe": "{name}-მა შეინახა \"{recipe}\"",
      "notificationPostedRecipe": "{name}-მა გამოაქვეყნა \"{recipe}\"",
      "notificationSharedRecipe": "{name}-მა გაგიზიარა \"{recipe}\"",
      "notificationSharedShoppingList": "{name}-მა გაგიზიარა საყიდლების სია",
      "search": "ძიება",
      "logout": "გასვლა",
      "logoutConfirmation": "დარწმუნებული ხარ, რომ გინდა გასვლა?",
      "recent": "უახლესი",
      "top": "ყველაზე პოპულარული",
      "sortBy": "დალაგების კრიტერიუმი",
      "retry": "ხელახლა ცდა",
      "cancel": "გაუქმება",
      "delete": "წაშლა",
      "add": "დამატება",
      "save": "შენახვა",
      "apply": "გამოყენება",
      "clearAll": "ყველას გასუფთავება",
      "applyFilters": "გაფილტვრა",
      "feedSortDiscovery": "აღმოჩენა",
      "feedTabForYou": "შენთვის",
      "sortSheetTitle": "დალაგება",
      "periodSheetTitle": "პერიოდი",
      "sortDiscoveryDesc": "რეცეპტები, რომლებიც ჯერ არ გინახავს",
      "sortRecentDesc": "ბოლოს დამატებული რეცეპტები",
      "sortTopDesc": "ყველაზე მოწონებული რეცეპტები",
      "followingRecentDesc": "გამოწერილი მზარეულების ახალი რეცეპტები",
      "followingTopDesc": "მათი ყველაზე მოწონებული რეცეპტები",
      "streakKeepGoing": "გააგრძელე სერია დღესაც",
      "streakDoneToday": "დღეს უკვე მოამზადე. ხვალ გააგრძელე!",
      "streakStartTitle": "დაიწყე სერია",
      "streakStartBody": "მოამზადე რეცეპტი და დააჭირე ღილაკს „მოვამზადე!“. სერია ითვლის, ზედიზედ რამდენი დღე ამზადებ.",
      "streakCardTitle": "{n}-დღიანი სერია",
      "myRecipes": "ჩემი რეცეპტები",
      "feedDiscoveryEmptyTitle": "ყველაფერი ნანახია!",
      "feedDiscoveryEmptySubtitle": "ყველა რეცეპტი ნანახია. მალე დაბრუნდი ახლისთვის.",
      "seeRecipesFromEveryone": "ნახე რეცეპტები ყველასგან",
      "following": "გამოწერილი",
      "seeRecipesFromPeopleYouFollow": "ნახე რეცეპტები გამოწერილი მზარეულებისგან",
      "popular": "პოპულარული",
      "mostPopularRecipes": "ყველაზე პოპულარული რეცეპტები",
      "trending": "ტრენდული",
      "trendingNow": "ამჟამად ტრენდული",
      "savedRecipes": "შენახული რეცეპტები",
      "viewYourBookmarkedRecipes": "ნახე შენი შენახული რეცეპტები",
      "analyticsStatistics": "ანალიტიკური სტატისტიკა",
      "viewTrackingStatistics": "ნახვების სტატისტიკის ნახვა",
      "profile": "პროფილი",
      "viewProfile": "პროფილის ნახვა",
      "allTime": "ყველა დროის",
      "last30Days": "ბოლო 30 დღე",
      "last7Days": "ბოლო 7 დღე",
      "timePeriod": "პერიოდი",
      "days": "დღეები",
      "windowDays": "დროის ინტერვალი (დღეებში)",
      "oneDay": "1 დღე",
      "threeDays": "3 დღე",
      "sevenDays": "7 დღე",
      "fourteenDays": "14 დღე",
      "thirtyDays": "30 დღე",
      "listView": "სიის ხედი",
      "fullScreenView": "სრული ეკრანის ხედი",
      "feedViewType": "ფიდის ხედი",
      "listViewDescription": "გადაახვიე რეცეპტის ბარათებს",
      "fullScreenViewDescription": "სრულეკრანიანი რეჟიმი",
      "noMoreItems": "მეტი ელემენტი არ არის",
      "noSavedRecipes": "შენახული რეცეპტები ცარიელია",
      "startBookmarkingRecipes": "შეინახე რეცეპტები და ისინი აქ გამოჩნდება",
      "noStatisticsAvailable": "სტატისტიკა მიუწვდომელია",
      "noRecipesFound": "რეცეპტი არ მოიძებნა",
      "tryDifferentSearch": "სცადე სხვა საძიებო სიტყვა",
      "searchShowingResultsFor": "ნაჩვენებია შედეგები: „{query}“",
      "searchNoExactMatches": "ზუსტი დამთხვევა ვერ მოიძებნა — ნაჩვენებია მსგავსი რეცეპტები",
      "noUsersFound": "მომხმარებელი არ მოიძებნა",
      "noResultsFound": "შედეგები არ მოიძებნა",
      "noRecentSearches": "ბოლო ძიებები არ არის",
      "searchHistoryWillAppear": "შენი ძიების ისტორია აქ გამოჩნდება",
      "recentSearches": "ბოლო ძიებები",
      "users": "მომხმარებლები",
      "recipes": "რეცეპტები",
      "seeAll": "ყველას ნახვა",
      "errorLoadingStatistics": "სტატისტიკის ჩატვირთვის შეცდომა",
      "noEventDataAvailable": "მოვლენების მონაცემები მიუწვდომელია",
      "noRecipeDataAvailable": "რეცეპტების მონაცემები მიუწვდომელია",
      "noDailyEventDataAvailable": "ყოველდღიური მოვლენების მონაცემები მიუწვდომელია",
      "noEventsRecorded": "მოვლენები არ არის",
      "noEventsAvailable": "მოვლენები მიუწვდომელია",
      "trySelectingDifferentFilter": "სცადე სხვა ფილტრი",
      "errorLoadingEvents": "მოვლენების ჩატვირთვის შეცდომა",
      "today": "დღეს",
      "yesterday": "გუშინ",
      "error": "შეცდომა",
      "addAvatar": "ავატარის დამატება",
      "updateAvatar": "ავატარის განახლება",
      "deleteAvatar": "ავატარის წაშლა",
      "areYouSureDeleteAvatar": "დარწმუნებული ხარ, რომ გინდა ავატარის წაშლა?",
      "followers": "გამომწერები",
      "followingTitle": "გამოწერილი",
      "totalLikes": "მოწონებები",
      "private": "პირადი",
      "thisUsersFollowersListIsPrivate": "ამ მომხმარებლის გამომწერების სია დახურულია",
      "noFollowers": "გამომწერები არ არიან",
      "thisUserDoesntHaveAnyFollowersYet": "ამ მომხმარებელს ჯერ არ ყავს გამომწერები",
      "thisUsersFollowingListIsPrivate": "ამ მომხმარებლის გამოწერების სია დახურულია",
      "notFollowingAnyone": "არავინ ყავს გამომოწერილი",
      "thisUserIsntFollowingAnyoneYet": "ამ მომხმარებელს ჯერ არვინ ყავს გამოწერილი",
      "privacy": "კონფიდენციალურობა",
      "privateFollowers": "პირადი გამომწერები",
      "privateFollowing": "პირადი გამოწერები",
      "hideYourFollowersListFromOthers": "დამალე შენი გამომწერების სია სხვებისგან",
      "hideYourFollowingListFromOthers": "დამალე შენი გამოწერების სია სხვებისგან",
      "title": "სათაური",
      "enterRecipeTitle": "შეიყვანე რეცეპტის სათაური",
      "description": "აღწერა",
      "describeYourRecipe": "შეიყვანე რეცეპტის აღწერა",
      "cuisine": "სამზარეულო",
      "cuisineExample": "მაგ., იტალიური, მექსიკური, აზიური",
      "cuisineGeorgian": "ქართული",
      "cuisineItalian": "იტალიური",
      "cuisineMexican": "მექსიკური",
      "cuisineChinese": "ჩინური",
      "cuisineJapanese": "იაპონური",
      "cuisineIndian": "ინდური",
      "cuisineThai": "ტაილანდური",
      "cuisineFrench": "ფრანგული",
      "cuisineMediterranean": "ხმელთაშუაზღვისპირული",
      "cuisineAmerican": "ამერიკული",
      "cuisineKorean": "კორეული",
      "minTimeMinutes": "მინ. დრო (წუთები)",
      "maxTimeMinutes": "მაქს. დრო (წუთები)",
      "prepTime": "მომზადების დრო",
      "difficulty": "სირთულე",
      "easy": "მარტივი",
      "medium": "საშუალო",
      "hard": "რთული",
      "addTag": "თეგის დამატება",
      "tags": "თეგები",
      "ingredients": "ინგრედიენტები",
      "ingredientUnit": "ინგრედიენტი",
      "items": "პროდუქტი",
      "cookingTimeMinutes": "მომზადების დრო (წუთები)",
      "minuteAbbreviation": "წთ",
      "servingSize": "პორცია",
      "perServing": "1 პორციაზე",
      "wholeDish": "მთელ კერძზე",
      "collections": "კოლექციები",
      "allSaved": "ყველა",
      "nSaved": "{count} შენახული",
      "searchSavedRecipes": "შენახული რეცეპტების ძებნა",
      "searchCollections": "კოლექციების ძებნა",
      "noMatches": "ვერ მოიძებნა",
      "nothingMatches": "\"{query}\" - ვერ მოიძებნა",
      "sortMostLiked": "ყველაზე მოწონებული",
      "sortAZ": "ა–ჰ",
      "createCollection": "კოლექციის შექმნა",
      "collectionName": "კოლექციის სახელი",
      "enterCollectionName": "შეიყვანე კოლექციის სახელი",
      "renameCollection": "კოლექციის გადარქმევა",
      "deleteCollection": "კოლექციის წაშლა",
      "deleteCollectionConfirm": "ნამდვილად გინდა ამ კოლექციის წაშლა? რეცეპტები დაბრუნდება სანიშნების მთავარ გვერდზე.",
      "collectionCreated": "კოლექცია შეიქმნა",
      "collectionRenamed": "კოლექციას შეეცვალა სახელი",
      "collectionDeleted": "კოლექცია წაიშალა",
      "addToCollection": "კოლექციაში დამატება",
      "recipeAddedToCollection": "კოლექციაში დაემატა",
      "recipeRemovedFromCollection": "კოლექციიდან წაიშალა",
      "noCollections": "კოლექციები ჯერ არ არის",
      "createFirstCollection": "შექმენი პირველი კოლექცია და დაალაგე შენახული რეცეპტები",
      "emptyCollection": "ამ კოლექციაში რეცეპტი არ არის",
      "addRecipesToCollection": "რეცეპტის დასამატებლად სანიშნის ხატულას დიდხანს დააჭირე და აირჩიე ეს კოლექცია",
      "nRecipesSingular": "{count} რეცეპტი",
      "nRecipesPlural": "{count} რეცეპტი",
      "nServingsSingular": "{count} პორცია",
      "nServingsPlural": "{count} პორცია",
      "createNew": "ახლის შექმნა",
      "create": "შექმნა",
      "removeFromCollection": "კოლექციიდან წაშლა",
      "removeRecipeFromCollectionConfirm": "წაიშალოს \"{title}\" ამ კოლექციიდან? რეცეპტი სანიშნებიდანაც წაიშლება.",
      "removeBookmark": "სანიშნის წაშლა",
      "removeBookmarkConfirm": "წაიშალოს \"{title}\" შენახული რეცეპტებიდან?",
      "bookmarkRemoved": "შენახული რეცეპტებიდან წაიშალა",
      "movedToCollection": "კოლექციაში გადავიდა",
      "regularBookmarks": "ჩვეულებრივი სანიშნები",
      "movedToBookmarks": "სანიშნებში გადავიდა",
      "recipeAlreadyInCollection": "რეცეპტი უკვე კოლექციაშია. ის გადავა ახალ კოლექციაში.",
      "nSelected": "{count} არჩეული",
      "moveToCollection": "კოლექციაში გადატანა",
      "removeBookmarks": "სანიშნების წაშლა",
      "removeSelectedBookmarksConfirm": "წაიშალოს {count} რეცეპტი შენახულებიდან?",
      "bulkMoveSuccess": "გადატანილია {count} რეცეპტი",
      "bulkRemoveSuccess": "წაშლილია {count} რეცეპტი",
      "selectAll": "ყველას არჩევა",
      "min": "მინ",
      "max": "მაქს",
      "quantity": "რაოდენობა",
      "quantityExample": "მაგ., 2",
      "unit": "ერთეული",
      "unitExample": "მაგ., ჭიქა",
      "cupsHint": "ჭიქა",
      "ingredient": "ინგრედიენტი",
      "ingredientExample": "მაგ., ფქვილი",
      "instruction": "ინსტრუქცია",
      "describeThisStep": "აღწერე ეს ნაბიჯი",
      "images": "სურათები",
      "cropImage": "სურათის კადრირება",
      "moveAndResize": "გადაადგილება და ზომის შეცვლა",
      "createRecipeTitle": "რეცეპტის შექმნა",
      "editRecipe": "რეცეპტის რედაქტირება",
      "switchToUsers": "მომხმარებლებზე გადართვა",
      "switchToRecipes": "რეცეპტებზე გადართვა",
      "filters": "ფილტრები",
      "searchUsers": "მომხმარებლების ძიება...",
      "enterIngredient": "მაგ.: ხახვი, პომიდორი",
      "matchThreshold": "შესაბამისობის ზღვარი:",
      "missing": "აკლია",
      "statistics": "სტატისტიკა",
      "events": "მოვლენები",
      "overallStatistics": "ზოგადი სტატისტიკა",
      "eventsByType": "მოვლენები ტიპის მიხედვით",
      "topRecipesLast30Days": "ტოპ რეცეპტები (ბოლო 30 დღე)",
      "dailyEventsLast30Days": "ყოველდღიური მოვლენები (ბოლო 30 დღე)",
      "totalEvents": "სულ მოვლენები",
      "uniqueUsers": "უნიკალური მომხმარებლები",
      "uniqueRecipes": "უნიკალური რეცეპტები",
      "last24Hours": "ბოლო 24 საათი",
      "last7DaysStat": "ბოლო 7 დღე",
      "last30DaysStat": "ბოლო 30 დღე",
      "total": "სულ",
      "eventTimeline": "მოვლენების ინტერვალები",
      "views": "ნახვები",
      "likes": "მოწონებები",
      "bookmarks": "შენახულები",
      "comments": "კომენტარები",
      "searches": "ძიებები",
      "all": "ყველა",
      "user": "მომხმარებელი",
      "recipe": "რეცეპტი",
      "eventsText": "მოვლენები",
      "english": "ინგლისური",
      "georgian": "ქართული",
      "language": "ენა",
      "changeAppLanguage": "აპლიკაციის ენის შეცვლა",
      "deleteRecipe": "რეცეპტის წაშლა",
      "areYouSureDeleteRecipe": "დარწმუნებული ხარ, რომ გინდა წაშლა",
      "thisActionCannotBeUndone": "ეს ქმედება შეუქცევადია.",
      "recipeDeletedSuccessfully": "რეცეპტი წარმატებით წაიშალა",
      "recipeCreatedSuccessfully": "რეცეპტი წარმატებით შეიქმნა",
      "recipeUpdatedSuccessfully": "რეცეპტი წარმატებით განახლდა",
      "likedBy": "მოწონებულია",
      "noLikesYet": "ჯერ არ არის მოწონებული",
      "notFound": "არ მოიძებნა",
      "somethingWentWrong": "რაღაც შეცდომა მოხდა",
      "steps": "ნაბიჯები",
      "noStepsYet": "ნაბიჯი ჯერ არ არის. დაამატე პირველი!",
      "noIngredientsYet": "ინგრედიენტი ჯერ არ არის. დაამატე პირველი!",
      "addCoverPhoto": "დაამატე გარეკანის ფოტო",
      "changeCoverPhoto": "გარეკანის ფოტოს შეცვლა",
      "removeCoverPhoto": "გარეკანის ფოტოს წაშლა",
      "selectCoverPhotoTitle": "აირჩიე გარეკანის ფოტო",
      "coverPhotoUpdated": "გარეკანის ფოტო განახლდა",
      "coverPhotoRemoved": "გარეკანის ფოტო წაიშალა",
      "noRecipesForCover": "ჯერ ატვირთე რეცეპტი ფოტოთი",
      "tapToUpload": "დააჭირე ასატვირთად",
      "basicInfo": "ძირითადი ინფორმაცია",
      "cookingDetails": "მომზადების დეტალები",
      "saveChanges": "ცვლილებების შენახვა",
      "publishRecipe": "რეცეპტის გამოქვეყნება",
      "settings": "პარამეტრები",
      "appPreferences": "აპის პარამეტრები",
      "feedPreferences": "ფიდის პარამეტრები",
      "quickAccess": "სწრაფი წვდომა",
      "library": "ბიბლიოთეკა",
      "signOut": "გამოსვლა",
      "signOutConfirmTitle": "გამოსვლა?",
      "signOutConfirmMessage": "დარწმუნებული ხარ, რომ გინდა გამოსვლა?",
      "appearance": "გაფორმება",
      "themeMode": "გაფორმების რეჟიმი",
      "system": "სისტემა",
      "light": "ნათელი",
      "dark": "მუქი",
      "account": "პროფილი",
      "about": "შესახებ",
      "version": "ვერსია",
      "followSystemTheme": "სისტემის გაფორმების მიხედვით",
      "lightTheme": "ნათელი გაფორმება",
      "darkTheme": "მუქი გაფორმება",
      "englishLanguage": "ინგლისური",
      "georgianLanguage": "ქართული",
      "helpAndSupport": "დახმარება და მხარდაჭერა",
      "termsAndPrivacy": "წესები და კონფიდენციალურობა",
      "editProfile": "პროფილის რედაქტირება",
      "profileUpdateInfo": "განაახლე შენი პროფილის ინფორმაცია. ცვლილებებს სხვა მომხმარებლებიც დაინახავენ.",
      "enterDisplayName": "შეიყვანე სახელი, რომელიც აპლიკაციაში გამოჩნდება",
      "displayNameTooLong": "გმაოსაჩენი სახელი უნდა იყოს მაქსიმუმ 100 სიმბოლო",
      "bio": "ბიოგრაფია",
      "enterBio": "მოგვიყევი შენს შესახებ",
      "bioTooLong": "ბიოგრაფია უნდა იყოს მაქსიმუმ 500 სიმბოლო",
      "saving": "მიმდინარეობს შენახვა...",
      "discardChanges": "გავაუქმოთ ცვლილებები?",
      "unsavedChangesMessage": "შეუნახავი ცვლილებები გაქვს. ნამდვილად გინდა მათი გაუქმება?",
      "discard": "გაუქმება",
      "termsOfService": "მომსახურების წესები",
      "privacyPolicy": "კონფიდენციალურობის პოლიტიკა",
      "termsAcceptanceTitle": "1. წესების თანხმობა",
      "termsAcceptanceContent": "Yummy-ს გამოყენებით თქვენ ეთანხმებით ამ შეთანხმების წესებსა და დებულებებს.",
      "termsLicenseTitle": "2. გამოყენების ლიცენზია",
      "termsLicenseContent": "ნებართვა გაქვთ Yummy-ს აპლიკაცია გამოიყენოთ პირადი, არაკომერციული მიზნებისთვის. ეს ლიცენზია არ მოიცავს:\n\n• სერვისის გადაყიდვას ან ქვე-ლიცენზირებას\n• სერვისის გამოყენებას ნებისმიერი კომერციული მიზნით\n• საავტორო უფლებების ან საკუთრებითი აღნიშვნების მოხსნას",
      "termsAccountsTitle": "3. მომხმარებლის ანგარიშები",
      "termsAccountsContent": "თქვენ პასუხისმგებელი ხართ თქვენი ანგარიშის მონაცემების კონფიდენციალურობის შენარჩუნებაზე. თქვენ ეთანხმებით:\n\n• ზუსტი და სრული ინფორმაციის მიწოდებას\n• პაროლის უსაფრთხო შენარჩუნებას\n• ნებისმიერი არაავტორიზებული გამოყენების შესახებ დაუყოვნებლივ შეტყობინებას",
      "termsContentTitle": "4. მომხმარებლის კონტენტი",
      "termsContentContent": "თქვენ რჩებით Yummy-ზე გამოქვეყნებული კონტენტის მფლობელად. კონტენტის გამოქვეყნებით, თქვენ გვაძლევთ კონტენტის გამოყენების, შეცვლისა და პლატფორმაზე ჩვენების უფლებას.",
      "termsProhibitedTitle": "5. აკრძალული გამოყენება",
      "termsProhibitedContent": "თქვენ არ შეგიძლიათ Yummy-ის გამოყენება:\n\n• ნებისმიერი კანონის ან რეგულაციის დარღვევისთვის\n• ინტელექტუალური საკუთრების უფლებების დარღვევისთვის\n• მავნე, შეურაცხმყოფელი ან უკანონო კონტენტის გამოსაქვეყნებლად\n• სპამის ან სხვა მომხმარებლების შევიწროებისთვის",
      "termsObjectionableTitle": "6. საზიანო კონტენტი და აბუზური მომხმარებლები",
      "termsObjectionableContent": "Yummy-ს გააჩნია ნულოვანი ტოლერანტობის პოლიტიკა საზიანო კონტენტისა და აბუზური ქცევის მიმართ.\n\nსაზიანო კონტენტი მოიცავს, მაგრამ არ შემოიფარგლება:\n• შეურაცხმყოფელი, სიძულვილით სავსე ან დისკრიმინაციული კონტენტი\n• ნებისმიერი მომხმარებლის შევიწროება, დამცირება ან მუქარა\n• სექსუალური ან ძალადობრივი მასალა\n• კონტენტი, რომელიც ექსპლუატაციას ან საფრთხეს უქმნის არასრულწლოვნებს\n• მცდარი ინფორმაცია ან მოტყუების მიზნით შექმნილი კონტენტი\n\nაბუზური ქცევა მოიცავს:\n• სხვა მომხმარებლების შევიწროება, მუქარა ან დაშინება\n• განმეორებითი არასასურველი კონტაქტი შეწყვეტის მოთხოვნის შემდეგ\n• სხვა მომხმარებლად ან საჯარო პირად თავის გასაღება\n• ინდივიდებზე ან ჯგუფებზე კოორდინირებული შეტევები\n\nმომხმარებლები, რომლებიც გამოაქვეყნებენ საზიანო კონტენტს ან ჩაერთვებიან აბუზურ ქცევაში, მათი კონტენტი წაიშლება, ხოლო ანგარიში დაიბლოკება ან სამუდამოდ გაუქმდება. ჩვენ სწრაფად ვრეაგირებთ ყველა სანდო შეტყობინებაზე.",
      "termsTerminationTitle": "7. შეწყვეტა",
      "termsTerminationContent": "ჩვენ ვიტოვებთ უფლებას დავხუროთ ან შევაჩეროთ თქვენი ანგარიში ნებისმიერ დროს ამ წესების დარღვევის შემთხვევაში.",
      "termsChangesTitle": "8. წესების ცვლილებები",
      "termsChangesContent": "ჩვენ ვიტოვებთ უფლებას, შევცვალოთ ეს წესები ნებისმიერ დროს. სერვისის გამოყენების გაგრძელება ცვლილებების შემდეგ ნიშნავს ახალ წესებზე თანხმობას.",
      "privacyCollectTitle": "1. ინფორმაცია, რომელსაც ვაგროვებთ",
      "privacyCollectContent": "ჩვენ ვაგროვებთ ინფორმაციას, რომელსაც პირდაპირ გვაწვდით, მათ შორის:\n\n• ანგარიშის ინფორმაცია (მომხმარებლის სახელი, ელფოსტა, საჩვენებელი სახელი)\n• თქვენ მიერ შექმნილი კონტენტი (რეცეპტები, კომენტარები, სურათები)\n• გამოყენების მონაცემები და ანალიტიკა\n• მოწყობილობის ინფორმაცია და იდენტიფიკატორები",
      "privacyUseTitle": "2. როგორ ვიყენებთ თქვენს ინფორმაციას",
      "privacyUseContent": "ჩვენ ვიყენებთ შეგროვებულ ინფორმაციას:\n\n• ჩვენი სერვისების მიწოდებისა და გაუმჯობესებისთვის\n• თქვენი გამოცდილების პერსონალიზაციისთვის\n• თქვენი ანგარიშის შესახებ კომუნიკაციისთვის\n• გამოყენების ნიმუშებისა და ტენდენციების ანალიზისთვის\n• უსაფრთხოების უზრუნველსაყოფად და თაღლითობის თავიდან ასაცილებლად",
      "privacySharingTitle": "3. ინფორმაციის გაზიარება",
      "privacySharingContent": "ჩვენ არ ვყიდით თქვენს პირად ინფორმაციას. ჩვენ შეიძლება გავაზიაროთ თქვენი ინფორმაცია მხოლოდ:\n\n• თქვენი თანხმობით\n• კანონიერი ვალდებულებების შესასრულებლად\n• ჩვენი უფლებებისა და უსაფრთხოების დასაცავად\n• სერვისების მიმწოდებლებთან, რომლებიც გვეხმარებიან (მკაცრი კონფიდენციალურობის შეთანხმებებით)",
      "privacySecurityTitle": "4. მონაცემების უსაფრთხოება",
      "privacySecurityContent": "ჩვენ ვიყენებთ შესაბამის ტექნიკურ და ორგანიზაციულ ზომებს თქვენი პირადი ინფორმაციის დასაცავად. თუმცა, ინტერნეტით გადაცემის არცერთი მეთოდი არ არის 100% უსაფრთხო.",
      "privacyRightsTitle": "5. თქვენი უფლებები",
      "privacyRightsContent": "თქვენ გაქვთ უფლება:\n\n• წვდომა თქვენს პირად ინფორმაციაზე\n• არასწორი ინფორმაციის შესწორება\n• თქვენი ანგარიშისა და მონაცემების წაშლა\n• ზოგიერთი მონაცემის დამუშავებაზე უარის თქმა\n• თქვენი მონაცემების ექსპორტი",
      "privacyCookiesTitle": "6. ქუქი და თვალყური",
      "privacyCookiesContent": "ჩვენ ვიყენებთ ქუქის და მსგავს ტექნოლოგიებს თქვენი გამოცდილებისა და მარკეტინგული წვდომის გასაუმჯობესებლად, გამოყენების ანალიზისთვის.",
      "privacyChildrenTitle": "7. ბავშვების კონფიდენციალურობა",
      "privacyChildrenContent": "Yummy არ არის განკუთვნილი 13 წლამდე მომხმარებლებისთვის. ჩვენ შეგნებულად არ ვაგროვებთ პირად ინფორმაციას 13 წლამდე ბავშვებისგან.",
      "privacyChangesTitle": "8. კონფიდენციალურობის პოლიტიკის ცვლილებები",
      "privacyChangesContent": "ჩვენ შეიძლება დროდადრო განვაახლოთ ჩვენი კონფიდენციალურობის პოლიტიკა. ჩვენ შეგატყობინებთ ნებისმიერი მნიშვნელოვანი ცვლილების შესახებ ახალი პოლიტიკის ამ გვერდზე განთავსებით.",
      "privacyContactTitle": "9. დაგვიკავშირდით",
      "privacyContactContent": "თუ გაქვთ კითხვები ამ კონფიდენციალურობის პოლიტიკის შესახებ, გთხოვთ დაგვიკავშირდეთ აპლიკაციის პარამეტრებით ან მხარდაჭერის არხებით.",
      "acceptTermsText": "ვეთანხმები ",
      "acceptTermsFull": "მე წავიკითხე და ვეთანხმები წესებსა და კონფიდენციალურობის პოლიტიკას",
      "viewFullTerms": "წესებისა და კონფიდენციალურობის პოლიტიკის სრული ნახვა",
      "termsSummary": "მთავარი პუნქტები: თქვენ პასუხისმგებელი ხართ თქვენი ანგარიშისთვის, თქვენ რჩებით თქვენი კონტენტის მფლობელად და თქვენ ეთანხმებით, რომ არ გამოიყენებთ სერვისს აკრძალული მიზნებისთვის.",
      "privacySummary": "ჩვენ ვაგროვებთ თქვენ მიერ მოწოდებულ ინფორმაციას, გამოყენების მონაცემებსა და მოწყობილობის ინფორმაციას. ჩვენ ვიყენებთ ამას ჩვენი სერვისების მიწოდებისა და გაუმჯობესებისთვის, თქვენი გამოცდილების პერსონალიზაციისა და უსაფრთხოების უზრუნველსაყოფად. ჩვენ არ ვყიდით თქვენს პირად ინფორმაციას.",
      "privacyRightsSummary": "თქვენ გაქვთ უფლება წვდომა, შესწორება, წაშლა და ექსპორტი თქვენი მონაცემების. თქვენ შეგიძლიათ უარი თქვათ ზოგიერთი მონაცემების დამუშავებიდან.",
      "verifyEmail": "ელფოსტის დადასტურება",
      "verifyEmailTitle": "დაადასტურე შენი ელფოსტა",
      "verifyEmailMessage": "დადასტურების კოდი გავაგზავნეთ {email}-ზე. ელფოსტის დასადასტურებლად შეიყვანე ის ქვემოთ.",
      "verificationCode": "დადასტურების კოდი",
      "enterVerificationCode": "შეიყვანე ელფოსტაზე მიღებული კოდი",
      "verify": "დადასტურება",
      "resendVerificationCode": "კოდის ხელახლა გაგზავნა",
      "verificationEmailSent": "დადასტურების ელფოსტა გაიგზავნა!",
      "pleaseEnterVerificationCode": "შეიყვანე დადასტურების კოდი",
      "wrongEmailSignOut": "არასწორი ელფოსტა? გამოსვლა",
      "wrongEmailSignOutConfirmTitle": "გამოსვლა?",
      "wrongEmailSignOutConfirmMessage": "სისტემიდან გამოხვალ და სწორი ელფოსტით ხელახლა დარეგისტრირებას შეძლებ.",
      "yourEmail": "შენი ელფოსტა",
      "verifyEmailSendPrompt": "6-ნიშნა კოდს გამოგიგზავნით {email}-ზე.\nდააჭირე ქვემოთ, როცა მზად იქნები.",
      "sendVerificationEmail": "დადასტურების კოდის გაგზავნა",
      "checkYourEmail": "შეამოწმე შენი ელფოსტა",
      "verifyEmailCodeSent": "6-ნიშნა კოდი გავაგზავნეთ {email}-ზე.\nანგარიშის დასადასტურებლად შეიყვანე ის ქვემოთ.",
      "newVerificationCodeSent": "ახალი კოდი გაიგზავნა {email}-ზე",
      "resetPassword": "პაროლის აღდგენა",
      "resetPasswordTitle": "აღადგინე პაროლი",
      "resetPasswordMessage": "შეიყვანე შენი ელფოსტის მისამართი და პაროლის აღსადგენ კოდს გამოგიგზავნით.",
      "resetCodeMessage": "6-ნიშნა კოდი გავაგზავნეთ {email}-ზე. შეიყვანე ის ქვემოთ ახალ პაროლთან ერთად.",
      "resetCode": "აღდგენის კოდი",
      "enterResetCode": "შეიყვანე აღდგენის კოდი",
      "sendResetCode": "აღდგენის კოდის გაგზავნა",
      "resendCode": "კოდის ხელახლა გაგზავნა",
      "resetCodeSent": "აღდგენის კოდი გაიგზავნა!",
      "newPassword": "ახალი პაროლი",
      "enterNewPassword": "შეიყვანე ახალი პაროლი",
      "confirmPassword": "პაროლის დადასტურება",
      "enterPasswordAgain": "შეიყვანე პაროლი ხელახლა",
      "passwordsDoNotMatch": "პაროლები არ ემთხვევა",
      "passwordTooShort": "პაროლი უნდა იყოს მინიმუმ 8 სიმბოლო",
      "passwordNeedsUppercase": "პაროლი უნდა შეიცავდეს მინიმუმ ერთ დიდ ასოს (A-Z)",
      "passwordNeedsLowercase": "პაროლი უნდა შეიცავდეს მინიმუმ ერთ პატარა ასოს (a-z)",
      "passwordNeedsNumber": "პაროლი უნდა შეიცავდეს მინიმუმ ერთ ციფრს (0-9)",
      "passwordNeedsSpecial": "პაროლი უნდა შეიცავდეს მინიმუმ ერთ სპეციალურ სიმბოლოს (მაგ. ! @ # ?)",
      "invalidCredentials": "ელფოსტა ან პაროლი არასწორია.",
      "emailOrUsernameTaken": "ეს ელფოსტა ან მომხმარებლის სახელი უკვე დაკავებულია.",
      "passwordResetSuccess": "პაროლი წარმატებით აღდგა!",
      "pleaseEnterResetCode": "შეიყვანე აღდგენის კოდი",
      "pleaseEnterPassword": "შეიყვანე პაროლი",
      "pleaseEnterEmail": "შეიყვანე შენი ელფოსტის მისამართი",
      "invalidEmail": "შეიყვანე სწორი ელფოსტის მისამართი",
      "backToLogin": "შესვლაზე დაბრუნება",
      "enterEmail": "შეიყვანე შენი ელფოსტა",
      "welcomeToYummy": "მოგესალმები Yummy-ში!",
      "chooseYourUsername": "რეგისტრაციის დასასრულებლად აირჩიე მომხმარებლის სახელი",
      "enterUsername": "შეიყვანე მომხმარებლის სახელი",
      "usernameRequired": "მომხმარებლის სახელი აუცილებელია",
      "usernameTooShort": "მომხმარებლის სახელი უნდა შეიცავდეს მინიმუმ 3 სიმბოლოს",
      "usernameTooLong": "მომხმარებლის სახელი უნდა შეიცავდეს მაქსიმუმ 30 სიმბოლოს",
      "usernameInvalidCharacters": "მომხმარებლის სახელი შეიძლება შეიცავდეს მხოლოდ ასოებს, რიცხვებს და ქვედა ხაზს",
      "usernameHelper": "3-30 სიმბოლო, მხოლოდ ასოები, რიცხვები და ქვედა ხაზი",
      "usernameInfo": "მომხმარებლის სახელს მოგვიანებით ვეღარ შეცვლი. აირჩიე ყურადღებით!",
      "continueButton": "გაგრძელება",
      "usernameTaken": "ეს მომხმარებლის სახელი უკვე დაკავებულია. აირჩიე სხვა.",
      "sessionExpired": "სესია ამოიწურა. ხელახლა შედი სისტემაში.",
      "completeYourProfile": "დასაწყებად შეავსე შენი პროფილი",
      "profileSetupInfo": "მომხმარებლის სახელი მუდმივია და ვერ შეიცვლება. საჩვენებელ სახელსა და ბიოგრაფიას პროფილიდან ნებისმიერ დროს შეცვლი.",
      "shoppingList": "საყიდლების სია",
      "syncing": "სინქრონიზაცია…",
      "updateAvailableTitle": "ხელმისაწვდომია განახლება",
      "updateAvailableMessage": "ხელმისაწვდომია ვერსია {version}. გასაგრძელებლად განაახლე აპი.",
      "updateNow": "განახლება",
      "manageYourShoppingList": "მართე შენი საყიდლების სია",
      "emptyShoppingList": "საყიდლების სია ცარიელია",
      "emptyShoppingListMessage": "საყიდლების სიის შესაქმნელად დაამატე ინგრედიენტები რეცეპტებიდან",
      "totalItems": "სულ ელემენტი",
      "checked": "მონიშნული",
      "remaining": "დარჩენილი",
      "clearChecked": "გასუფთავება",
      "shoppingItemsCount": "{checked}/{total} ელემენტი",
      "clearCheckedItems": "გავასუფთაო მონიშნული ელემენტები?",
      "clearCheckedItemsMessage": "ეს ამოშლის ყველა მონიშნულ ელემენტს შენი საყიდლების სიიდან.",
      "clearAllItems": "გავასუფთაო ყველა ელემენტი?",
      "clearAllItemsMessage": "ეს ამოშლის ყველა ელემენტს შენი საყიდლების სიიდან. ამ მოქმედებას ვერ გააუქმებ.",
      "clear": "გასუფთავება",
      "removeRecipeItems": "ამოვშალო რეცეპტის ელემენტები?",
      "removeRecipeItemsMessage": "ამოვშალო ყველა ელემენტი {recipe}-დან?",
      "remove": "ამოშლა",
      "checkAll": "ყველას მონიშვნა",
      "uncheckAll": "ყველას მოხსნა",
      "removeRecipe": "რეცეპტის ამოშლა",
      "addToShoppingList": "სიაში დამატება",
      "nItemsAddedToList": "{n} ელემენტი დაემატა საყიდლების სიას",
      "view": "ნახვა",
      "dismiss": "დახურვა",
      "unableToConnect": "სერვერთან დაკავშირება ვერ მოხერხდა. შეამოწმე ინტერნეტთან კავშირი და სცადე ხელახლა.",
      "requestTimedOut": "მოთხოვნის დრო ამოიწურა. სცადე ხელახლა.",
      "connectionInterrupted": "კავშირი შეწყდა. სცადე ხელახლა.",
      "uploadCancelled": "ატვირთვა გაუქმდა. სცადე ხელახლა.",
      "needToLogIn": "ამ ქმედების შესასრულებლად საჭიროა შესვლა.",
      "noPermission": "ამ მოქმედების შესრულების უფლება არ გაქვს.",
      "itemNotFound": "მოთხოვნილი ელემენტი ვერ მოიძებნა.",
      "invalidInput": "არასწორი მონაცემები. შეამოწმე და სცადე ხელახლა.",
      "invalidRequest": "არასწორი მოთხოვნა. შეამოწმე შეყვანილი მონაცემები და სცადე ხელახლა.",
      "actionConflict": "ეს მოქმედება ეწინააღმდეგება მიმდინარე მდგომარეობას. განაახლე და სცადე ხელახლა.",
      "fileTooLarge": "ფაილი ძალიან დიდია. გამოიყენე უფრო პატარა ფაილი.",
      "invalidData": "მონაცემები არასწორია. შეამოწმე შეყვანილი მონაცემები.",
      "tooManyRequests": "ძალიან ბევრი მოთხოვნა. მოიცადე და სცადე ხელახლა.",
      "serverError": "სერვერის შეცდომა. სცადე მოგვიანებით.",
      "errorOccurred": "შეცდომა. სცადე ხელახლა.",
      "minTimeCannotBeGreater": "მინიმალური დრო არ შეიძლება იყოს მაქსიმალურ დროზე მეტი",
      "minCookingTimeCannotBeGreater": "მინიმალური მომზადების დრო არ შეიძლება იყოს მაქსიმალურ დროზე მეტი",
      "minCookingTimeMustBeValidNumber": "მინიმალური მომზადების დრო უნდა იყოს სწორი რიცხვი",
      "maxCookingTimeMustBeValidNumber": "მაქსიმალური მომზადების დრო უნდა იყოს სწორი რიცხვი",
      "pleaseAddAtLeastOneIngredient": "დაამატე მინიმუმ ერთი ინგრედიენტი",
      "pleaseAddAtLeastOneStep": "დაამატე მინიმუმ ერთი ნაბიჯი",
      "ingredientNameRequired": "ინგრედიენტი {index}: სახელი აუცილებელია",
      "stepInstructionRequired": "ნაბიჯი {index}: ინსტრუქცია აუცილებელია",
      "pleaseFillInRequiredFields": "გაასწორე შემდეგი:",
      // to here
      "recipeTitleRequired": "რეცეპტის სათაური აუცილებელია",
      "helpWelcomeTitle": "კეთილი იყოს შენი მობრძანება დახმარებისა და მხარდაჭერის გვერდზე",
      "helpWelcomeMessage": "Yummy-ზე მხოლოდ ერთი დეველოპერი მუშაობს. მხარდაჭერის გუნდი არ მყავს, მაგრამ ყველაფერში შევეცდები დაგეხმარო! ჯერ ხშირად დასმულ კითხვებს გადახედე და თუ მაინც დაგჭირდება დახმარება, დამიკავშირდი.",
      "faq": "ხშირად დასმული კითხვები",
      "faqHowToCreateRecipe": "როგორ შევქმნა რეცეპტი?",
      "faqHowToCreateRecipeAnswer": "დააჭირე '+' ღილაკს ნავიგაციის ზოლში. შეავსე რეცეპტის დეტალები — სათაური, აღწერა, ინგრედიენტები, ნაბიჯები, ფოტოები — და შეინახე.",
      "faqHowToSaveRecipe": "როგორ შევინახო რეცეპტი?",
      "faqHowToSaveRecipeAnswer": "რეცეპტზე დააჭირე სანიშნის ხატულას. შენახულ რეცეპტებს პროფილში, 'შენახულ რეცეპტებში' ნახავ. კოლექციაში ჩასამატებლად ხატულას დიდხანს დააჭირე.",
      "faqHowToSearch": "როგორ ვიპოვო რეცეპტი?",
      "faqHowToSearchAnswer": "გამოიყენე ძიების ხატულა ნავიგაციის ზოლში. შეგიძლია მოძებნო რეცეპტის სახელით, ინგრედიენტებით ან სამზარეულოს ტიპით. შედეგების დასავიწროებლად გამოიყენე ფილტრები.",
      "faqPantry": "როგორ ვიპოვო რეცეპტი იმით, რაც სახლში მაქვს?",
      "faqPantryAnswer": "გახსენი ძიება და აირჩიე 'ინგრედიენტებით'. დაწერე, რა გაქვს, და ნახავ რეცეპტებს, რომლებიც ყველაზე მეტად შეესაბამება. პროცენტი გეუბნება, რეცეპტის რა ნაწილი უკვე გაქვს: 50% ნიშნავს, რომ 6 ინგრედიენტიდან 3 გაქვს. რაც აკლია, წითლად წერია. მარილი, წყალი და ზეთი არ ითვლება.",
      "faqCookingMode": "როგორ მოვამზადო რეცეპტი ნაბიჯ-ნაბიჯ?",
      "faqCookingModeAnswer": "რეცეპტზე დააჭირე 'მომზადების დაწყებას'. ნაბიჯებს სათითაოდ ნახავ და ეკრანი არ ჩაქრება. ზოგ Android ტელეფონზე შემდეგ ნაბიჯზე ხელის გადატარებითაც გადახვალ: ხელი ტელეფონის ზედა ნაწილს გადაატარე. ამას ხელის ხატულით ჩართავ ან გამორთავ.",
      "faqCalories": "კალორიები მთელ კერძზეა თუ ერთ პორციაზე?",
      "faqCaloriesAnswer": "თუ რეცეპტში წერია, რამდენი პორცია გამოდის, კალორიები ერთ პორციაზეა. თუ არ წერია, მთელ კერძზე. რიცხვის გვერდით ყოველთვის წერია, რომელია. კალორიები სავარაუდოა და ინგრედიენტებისა და მათი რაოდენობის მიხედვით ითვლება.",
      "faqShoppingList": "როგორ მუშაობს საყიდლების სია?",
      "faqShoppingListAnswer": "რეცეპტზე მონიშნე, რაც უკვე გაქვს, და ინგრედიენტების თავზე დააჭირე 'საყიდლების სიაში'. სიაში მხოლოდ დანარჩენი დაემატება. სიას პროფილში ნახავ. 'ხელით დამატებულში' შეგიძლია შენც ჩაამატო, რაც გინდა.",
      "faqHowToFollowUser": "როგორ გამოვიწერო სხვა მომხმარებელი?",
      "faqHowToFollowUserAnswer": "გადადი მზარეულის პროფილზე და დააჭირე 'გამოწერა' ღილაკს. მის რეცეპტებს შენს 'გამოწერილი' ლენტაში ნახავ.",
      "faqAccountIssues": "პრობლემა მაქვს ჩემს ანგარიშთან. რა უნდა გავაკეთო?",
      "faqAccountIssuesAnswer": "სცადე აპლიკაციიდან გასვლა და ხელახლა შესვლა. თუ პაროლი დაგავიწყდა, გამოიყენე პაროლის აღდგენა შესვლის ეკრანზე. თუ პრობლემა ისევ გაქვს, დაგვიკავშირდი ქვემოთ მოცემული ინფორმაციით.",
      "faqAppNotWorking": "აპლიკაცია სწორად არ მუშაობს. რა შემიძლია გავაკეთო?",
      "faqAppNotWorkingAnswer": "ჯერ სცადე აპლიკაციის დახურვა და ხელახლა გახსნა. თუ არ გიშველა, გადატვირთე მოწყობილობა. დარწმუნდი, რომ ინტერნეტთან სტაბილური კავშირი გაქვს. თუ პრობლემა არ მოგვარდა, შეგვატყობინე შეცდომების შეტყობინების განყოფილებიდან.",
      "reportIssues": "პრობლემებისა და შეცდომების შეტყობინება",
      "reportIssuesInstructions": "შეცდომის ან პრობლემის შეტყობინებისას მოგვაწოდე შემდეგი ინფორმაცია:",
      "reportIssuesAppVersion": "აპლიკაციის ვერსია (ნაჩვენებია ქვემოთ)",
      "reportIssuesDeviceInfo": "შენი მოწყობილობის ტიპი და OS ვერსია",
      "reportIssuesStepsToReproduce": "ნაბიჯები პრობლემის გამოსაწვევად",
      "reportIssuesScreenshots": "სურათები, თუ შესაძლებელია",
      "reportIssuesExpectedBehavior": "რას ელოდი, რომ მოხდებოდა",
      "reportIssuesNote": "შენიშვნა: როგორც სოლო დეველოპერს, შეიძლება არ შემეძლოს დაუყოვნებლივ პასუხის გაცემა, მაგრამ მე განვიხილავ ყველა შეტყობინებას და ვმუშაობ გამოსწორებებზე პრიორიტეტის მიხედვით.",
      "contactUs": "დაგვიკავშირდი",
      "contactEmail": "ელფოსტის მხარდაჭერა",
      "copyEmailAddress": "ელფოსტის მისამართის კოპირება",
      "copyEmailAddressSubtitle": "დააკოპირე მხარდაჭერის ელფოსტა",
      "emailCopiedToClipboard": "ელფოსტის მისამართი დაკოპირდა ბუფერში",
      "appInformation": "აპლიკაციის ინფორმაცია",
      "appDescription": "შენი პირადი რეცეპტების კოლექცია და გაზიარების პლატფორმა",
      "versionCopiedToClipboard": "ვერსია დაკოპირდა ბუფერში",
      "tourWelcomeTitle": "კეთილი იყოს შენი მობრძანება Yummy-ში!",
      "tourPickIngredients": "რა გაქვს ახლა სახლში? მონიშნე ოთხი მაინც და გაჩვენებთ, რისი მომზადება შეგიძლია.",
      "tourPickMore": "მონიშნე კიდევ {n} და უკეთეს რეცეპტებს გაჩვენებთ",
      "tourShowRecipes": "მაჩვენე რეცეპტები",
      "tourClosest": "ეს რეცეპტები ყველაზე ახლოსაა იმასთან, რაც გაქვს",
      "tourMatchTitle": "{percent}%: {total} ინგრედიენტიდან {have} გაქვს",
      "tourMatchMissing": "რაც აკლია, წითლად წერია.",
      "tourMatchMore": "დააჭირე „შეცვლას“, დაამატე, რაც კიდევ გაქვს, და უკეთეს რეცეპტებს იპოვი.",
      "tourAnythingElse": "სხვა რამეც გაქვს?",
      "tourAddMore": "დააჭირე „შეცვლას“ და დაამატე. რამდენიმეს ერთად თუ წერ, მძიმით გამოყავი: ხახვი, პომიდორი",
      "tourDoneTitle": "ყველაფერი მზადაა!",
      "tourDoneDescription": "ინგრედიენტებით ძიება ყოველთვის აქ არის.",
      "howYummyWorks": "როგორ მუშაობს Yummy",
      "gotIt": "გასაგებია",
      "attPermissionTitle": "პერსონალიზებული გამოცდილება",
      "attPermissionSubtitle": "Yummy რეკლამების წყალობით რჩება უფასო. თრექინგის ნებართვა გვეხმარება, გაჩვენოთ რეკლამები, რომლებიც შენთვის საინტერესოა.",
      "attPermissionBenefit1": "ნაკლები შეუსაბამო რეკლამა",
      "attPermissionBenefit1Description": "ნახე რეკლამები, რომლებიც შენს ინტერესებს შეესაბამება",
      "attPermissionBenefit2": "უკეთესი გამოცდილება",
      "attPermissionBenefit2Description": "დაეხმარე აპლიკაციას, რომ უფასო დარჩეს, და ისიამოვნე უკეთესი გამოცდილებით",
      "attPermissionNote": "შენი მონაცემები არასოდეს გაიყიდება. ეს მხოლოდ შენს გამოცდილებას აუმჯობესებს.",
      "attPermissionAllow": "გაგრძელება",
      "attPermissionSkip": "არა, მადლობა",
      "attPermissionTapAllow": "დააჭირე \"Allow\"",
      "commentPostedSuccessfully": "კომენტარი წარმატებით დაიდო",
      "skip": "გამოტოვება",
      "tapToAdd": "დაამატე",
      "monthJanuary": "იანვარი",
      "monthFebruary": "თებერვალი",
      "monthMarch": "მარტი",
      "monthApril": "აპრილი",
      "monthMay": "მაისი",
      "monthJune": "ივნისი",
      "monthJuly": "ივლისი",
      "monthAugust": "აგვისტო",
      "monthSeptember": "სექტემბერი",
      "monthOctober": "ოქტომბერი",
      "monthNovember": "ნოემბერი",
      "monthDecember": "დეკემბერი",
      "monthJan": "იან",
      "monthFeb": "თებ",
      "monthMar": "მარ",
      "monthApr": "აპრ",
      "monthMayShort": "მაი",
      "monthJun": "ივნ",
      "monthJul": "ივლ",
      "monthAug": "აგვ",
      "monthSep": "სექ",
      "monthOct": "ოქტ",
      "monthNov": "ნოე",
      "monthDec": "დეკ",
      "timeJustNow": "ახლახან",
      "timeMinutesAgo": "წთ წინ",
      "timeHoursAgo": "სთ წინ",
      "timeDaysAgo": "დღე წინ",
      "timeWeeksAgo": "კვ წინ",
      "share": "გაზიარება",
      "shareRecipe": "რეცეპტის გაზიარება",
      "shareShoppingList": "სიის გაზიარება",
      "manageSharing": "გაზიარების მართვა",
      "sharedWith": "გაზიარებულია",
      "sharedWithNPeopleSingular": "გაზიარებულია {count} ადამიანთან",
      "sharedWithNPeoplePlural": "გაზიარებულია {count} ადამიანთან",
      "sharedBy": "გააზიარა",
      "unshare": "წაშლა",
      "selectFollowers": "აირჩიე, ვის გინდა გაუზიარო",
      "searchFollowers": "გამომწერების ძებნა",
      "noFollowersToShareWith": "გასაზიარებლად გამომწერები არ გყავს",
      "alreadyShared": "უკვე გაზიარებული",
      "shareWithPeople": "გაზიარება",
      "shareWithNPeopleSingular": "{count} ადამიანთან გაზიარება",
      "shareWithNPeoplePlural": "{count} ადამიანთან გაზიარება",
      "shareType": "გაზიარების ტიპი",
      "readOnly": "მხოლოდ ნახვა",
      "collaborative": "კოლაბორაციული",
      "readOnlyDescription": "სხვებს შეუძლიათ ნახვა, მაგრამ ვერ შეცვლიან",
      "collaborativeDescription": "სხვებს შეუძლიათ ელემენტების მონიშვნა/მოხსნა",
      "sharedRecipes": "გაზიარებული რეცეპტები",
      "likedRecipes": "მოწონებული რეცეპტები",
      "sharedShoppingLists": "გაზიარებული სიები",
      "recipesSharedWithYou": "შენთან გაზიარებული რეცეპტები",
      "listsSharedWithYou": "შენთან გაზიარებული სიები",
      "noSharedRecipes": "შენთან ჯერ არცერთი რეცეპტი არ არის გაზიარებული",
      "noSharedShoppingLists": "შენთან ჯერ არცერთი სია არ არის გაზიარებული",
      "recipeSharedSuccess": "რეცეპტი წარმატებით გაზიარდა!",
      "shoppingListSharedSuccess": "სია წარმატებით გაზიარდა!",
      "unshareConfirmation": "წვდომა ამოღებულია",
      "viewSharedWith": "ნახე, ვისთან არის გაზიარებული",
      "shoppingListOf": "სიის მფლობელი",
      "notSharedWithAnyone": "არავისთან არ არის გაზიარებული",
      "removeAccess": "წვდომის ამოღება",
      "removeAccessConfirm": "დარწმუნებული ხარ, რომ გინდა ამ მომხმარებლისთვის წვდომის მოხსნა?",
      "viewOnlyList": "მხოლოდ სანახავად",
      "collaborativeList": "კოლაბორაციული სია",
      "cannotModifyReadOnly": "ეს სია მხოლოდ სანახავადაა. ელემენტებს ვერ შეცვლი.",
      "canCheckItemsCollaborative": "ამ სიაში ელემენტების მონიშვნა და მოხსნა შეგიძლია.",
      "selectRecipesToShare": "აირჩიე რეცეპტები გასაზიარებლად",
      "selectRecipesDescription": "აირჩიე, რომელი რეცეპტის ინგრედიენტები გინდა გაუზიარო შენს გამომწერებს",
      "noRecipesInShoppingList": "საყიდლების სიაში რეცეპტები არ არის",
      "selectRecipes": "აირჩიე რეცეპტები",
      "shareSelectedRecipes": "არჩეული რეცეპტების გაზიარება",
      "removeSharedRecipe": "გაზიარებული რეცეპტის წაშლა",
      "removeSharedRecipeConfirm": "წაიშალოს ეს რეცეპტი შენი გაზიარებული რეცეპტებიდან? ორიგინალ რეცეპტზე ეს არ იმოქმედებს.",
      "sharedRecipeRemoved": "რეცეპტი წაიშალა შენი გაზიარებული სიიდან",
      "removeSharedList": "გაზიარებული სიის წაშლა",
      "removeSharedListConfirm": "წაიშალოს ეს სია შენი გაზიარებული სიებიდან? მფლობელის სიაზე ეს არ იმოქმედებს.",

      // Reporting
      "report": "დარეპორტება",
      "reportRecipe": "რეცეპტის დარეპორტება",
      "reportComment": "კომენტარის დარეპორტება",
      "reportUser": "მომხმარებლის დარეპორტება",
      "reportContent": "კონტენტის დარეპორტება",
      "reportReason": "დარეპორტების მიზეზი",
      "whyReporting": "რატომ აგზავნი რეპორტს ამ კონტენტზე?",
      "selectReportReason": "აირჩიე მიზეზი",
      "reportReasonSpam": "სპამი ან შეცდომაში შემყვანი კონტენტი",
      "reportReasonInappropriate": "არაადეკვატური ან შეურაცხმყოფელი კონტენტი",
      "reportReasonHarassment": "შევიწროება ან ბულინგი",
      "reportReasonCopyright": "საავტორო უფლებების დარღვევა",
      "reportReasonMisinformation": "მცდარი ინფორმაცია ან საზიანო რჩევა",
      "reportReasonOther": "სხვა",
      "reportAdditionalDetails": "დამატებითი დეტალები (არასავალდებულო)",
      "reportAdditionalDetailsHint": "საჭიროების შემთხვევაში მიუთითე დამატებითი დეტალები",
      "reportSubmit": "რეპორტის გაგზავნა",
      "reportSubmitting": "იგზავნება...",
      "reportSuccess": "რეპორტი წარმატებით გაიგზავნა",
      "reportSuccessMessage": "მადლობა რეპორტისთვის. მას რაც შეიძლება მალე განვიხილავთ.",
      "reportFailed": "რეპორტის გაგზავნა ვერ მოხერხდა",
      "reportContentNotFound": "კონტენტი ვერ მოიძებნა",
      "reportLoginRequired": "რეპორტის გასაგზავნად შედი სისტემაში",

      // Ban / Account restrictions
      "accountPermanentlyBanned": "ანგარიში სამუდამოდ შეჩერებულია",
      "accountPermanentlyBannedMessage": "შენი ანგარიში სამუდამოდ შეჩერდა საზოგადოების წესების განმეორებითი დარღვევის გამო.",
      "accountSoftBanned": "ანგარიში დროებით შეჩერებულია",
      "accountSoftBannedUntil": "შენი ანგარიში შეჩერებულია {date}-მდე. დათვალიერება შეგიძლია, მაგრამ ვერც გამოაქვეყნებ და ვერც დააკომენტარებ.",
      "cannotPostWhileBanned": "შეჩერებული ანგარიშით ვერ გამოაქვეყნებ",
      "cannotCommentWhileBanned": "შეჩერებული ანგარიშით ვერ დააკომენტარებ",
      "violationWarning2": "გაფრთხილება: კიდევ 1 დარღვევა გამოიწვევს 7-დღიან შეჩერებას",
      "violationWarning5": "გაფრთხილება: კიდევ 1 დარღვევა გამოიწვევს სამუდამო ბანს",
      "ok": "კარგი",
      "reportPleaseSelectReason": "აირჩიე რეპორტის მიზეზი",
      "reportConfirmTitle": "გავაგზავნო რეპორტი?",
      "reportConfirmMessage": "დარწმუნებული ხარ, რომ გინდა ამ კონტენტის დარეპორტება? ეს ჩვენი საზოგადოების უსაფრთხოებას ეხმარება.",
      "flaggedContent": "დარეპორტებული კონტენტი",
      "flaggedContentMessage": "ეს კონტენტი დარეპორტებულია მრავალი მომხმარებლის მიერ",
      "showAnyway": "მაინც ნახვა",

      // Recipe Categories
      "categories": "კატეგორიები",
      "allCategories": "ყველა",
      "categoryBreakfast": "საუზმე",
      "categoryLunch": "სადილი",
      "categoryDinner": "ვახშამი",
      "categoryDessert": "დესერტი",
      "categorySnack": "წასახემსებელი",
      "categoryAppetizer": "მადის აღმძვრელი",
      "categorySoup": "წვნიანი",
      "categorySalad": "სალათი",
      "categoryDrinks": "სასმელები",
      "categoryQuickMeals": "სწრაფი კერძები",
      "categoryHealthy": "ჯანსაღი",

      // Dietary Preferences
      "dietaryPreferences": "დიეტა",
      "dietaryVegan": "ვეგანური",
      "dietaryVegetarian": "ვეგეტარიანული",
      "dietaryGlutenFree": "გლუტენის გარეშე",
      "dietaryDairyFree": "რძის გარეშე",
      "dietaryKeto": "კეტო",
      "dietaryLowCarb": "დაბალი ნახშირწყლები",
      "dietaryHighProtein": "მაღალი ცილა",
      "dietarySugarFree": "შაქრის გარეშე",
      "dietaryNutFree": "თხილის გარეშე",
      "dietaryPaleo": "პალეო",

      // Comments Screen
      "deleteCommentTitle": "კომენტარის წაშლა?",
      "deleteCommentMessage": "ეს წაშლის ამ კომენტარის ყველა პასუხსაც.",
      "youLabel": "შენ",
      "replyAction": "პასუხი",
      "hideReplies": "დამალვა",
      "noCommentsYet": "კომენტარები ჯერ არ არის",
      "beFirstToComment": "იყავი პირველი, ვინც გაუზიარებს თავის მოსაზრებებს!",
      "couldntLoadComments": "კომენტარების ჩატვირთვა ვერ მოხერხდა",
      "replyingTo": "პასუხი: ",
      "writeAReply": "დაწერე პასუხი...",
      "shareYourThoughts": "გააზიარე შენი აზრი...",
      "postComment": "კომენტარის გამოქვეყნება",
      "logInToComment": "კომენტარის დასაწერად შედი სისტემაში",
      "commentCountSingular": "{count} კომენტარი",
      "commentCountPlural": "{count} კომენტარი",
      "replyCountSingular": "{count} პასუხი",
      "replyCountPlural": "{count} პასუხი",
      "showMoreRepliesSingular": "კიდევ {count} პასუხის ჩვენება",
      "showMoreRepliesPlural": "კიდევ {count} პასუხის ჩვენება",

      // Follow/unfollow
      "follow": "გამოწერა",
      "followingUser": "გამოწერილი",
      "nowFollowingUser": "{username} გამოწერილია",
      "unfollowedUser": "{username} გამოწერა გაუქმდა",

      // Login required
      "logInToViewProfiles": "პროფილის სანახავად შედი სისტემაში",

      // Email verification gate
      "emailGateTitle": "დაადასტურე შენი ელფოსტა",
      "emailGateMessage": "გასაგრძელებლად დაადასტურე ელფოსტის მისამართი ({email}).",
      "emailGateButton": "ელფოსტის დადასტურება",

      // Push notification prompt
      "pushPromptTitle": "არ გამოტოვო შენთვის საინტერესო სიახლეები!",
      "pushPromptDescription": "ჩართე შეტყობინებები, რომ სიახლეები არ გამოგრჩეს.",
      "pushPromptAllow": "შეტყობინებების ჩართვა",

      // Privacy
      "followersListPrivate": "ამ მომხმარებლის გამომწერების სია დახურულია",
      "followingListPrivate": "ამ მომხმარებლის გამოწერების სია დახურულია",

      // Expandable text
      "showMore": "მეტი",
      "showLess": "ნაკლები",
      "nMore": "+{count} მეტი",

      // Verification
      "verificationCodeMustBe6Digits": "დამადასტურებელი კოდი უნდა იყოს ზუსტად 6 ციფრი",
      "resetCodeMustBe6Digits": "აღდგენის კოდი უნდა იყოს ზუსტად 6 ციფრი",

      // Pantry / ingredients
      "addAtLeastOneIngredient": "დაამატე მინიმუმ ერთი ინგრედიენტი",

      // Sharing
      "recipeNotSharedWithAnyone": "ეს რეცეპტი არავისთან არ არის გაზიარებული",

      // Success messages
      "allNotificationsMarkedAsRead": "ყველა შეტყობინება წაკითხულად მონიშნულია",
      "profileUpdatedSuccessfully": "პროფილი წარმატებით განახლდა",
      "avatarUpdatedSuccessfully": "ავატარი წარმატებით განახლდა",
      "avatarRemovedSuccessfully": "ავატარი წარმატებით წაიშალა",
      "privacySettingsUpdated": "კონფიდენციალურობის პარამეტრები განახლდა",

      // Notification empty states
      "noUnreadNotifications": "წაუკითხავი შეტყობინებები არ არის",
      "noNotifications": "შეტყობინებები არ არის",
      "allCaughtUp": "ყველაფერი წაკითხული გაქვს!",
      "notificationsEmptyDescription": "შეტყობინებებს აქ ნახავ, როცა ვინმე შენს კონტენტზე რეაგირებს",

      // Profile empty states
      "noRecipesYet": "რეცეპტები ჯერ არ არის",
      "createYourFirstRecipe": "შექმენი შენი პირველი რეცეპტი!",
      "userNoRecipesYet": "ამ მომხმარებელს ჯერ არ აქვს რეცეპტები",
      "recipeCount": "{count} რეცეპტი",
      "noLikedRecipesYet": "მოწონებული რეცეპტი ჯერ არ არის",
      "likedRecipesEmptyDescription": "მოწონებული რეცეპტები აქ გამოჩნდება",
      "select": "მონიშვნა",
      "moreOptions": "მეტი",
      "userNotFound": "მომხმარებელი ვერ მოიძებნა",

      // Profile tabs

      // Follower search
      "noFollowersFound": "გამომწერები ვერ მოიძებნა",

      // Recipe Draft
      "draftFound": "შენახული რეცეპტი",
      "draftFoundMessage": "გაქვს შენახული რეცეპტი, რომლის ატვირთვაც არ დაგისრულებია. გინდა გაგრძელება?",
      "continueDraft": "გაგრძელება",
      "startFresh": "თავიდან დაწყება",

      // Create / edit recipe
      "optional": "არასავალდებულო",
      "draftSaved": "მონახაზი შენახულია",
      "sectionPhotos": "ფოტოები",
      "sectionBasics": "მთავარი",
      "sectionDetails": "დეტალები",
      "sectionMethod": "მომზადება",
      "addPhotos": "ფოტოების დამატება",
      "coverPhotoHint": "პირველი ფოტო გამოჩნდება გარეკანად",
      "coverBadge": "გარეკანი",
      "nPhotos": "{n} ფოტო",
      "removePhoto": "ფოტოს წაშლა",
      "photoCount": "{count} / {max}",
      "cropPhoto": "მოჭრა",
      "photoRemoved": "ფოტო წაიშალა",
      "undo": "დაბრუნება",
      "shoppingManualTab": "ხელით დამატებული",
      "byRecipe": "რეცეპტებით",
      "byIngredient": "ინგრედიენტებით",
      "asAdded": "დამატების მიხედვით",
      "manualItemHint": "დაამატე, მაგ. რძე",
      "noUnit": "ერთეულის გარეშე",
      "manualEmptyTitle": "ჯერ არაფერია",
      "manualEmptyBody": "დაამატე ის, რაც რეცეპტში არ არის — მაგალითად, რძე ან პური.",
      "removeMergedItems": "წაიშალოს {name} ({n} პროდუქტი)?",
      "exploreRecipes": "რეცეპტების ნახვა",
      "findPeople": "ადამიანების ძებნა",
      "clearFilters": "ფილტრების მოხსნა",
      "addAnItem": "დამატება",
      "startCooking": "მომზადების დაწყება",
      "stepNOfM": "ნაბიჯი {n} / {m}",
      "nextStep": "შემდეგი",
      "previousStep": "უკან",
      "finishCooking": "დასრულება",
      "cookingDoneTitle": "მზადაა!",
      "cookingDoneBody": "მონიშნე მომზადებულად. სერია ითვლის, ზედიზედ რამდენი დღე ამზადებ.",
      "handWaveOnTooltip": "ხელის აქნევა: ჩართულია",
      "handWaveOffTooltip": "ხელის აქნევა: გამორთულია",
      "handWaveTurnedOff": "ხელის აქნევა გამოირთო",
      "handWaveHint": "შემდეგ ნაბიჯზე გადასასვლელად ხელი გადაატარე ტელეფონის ზედა ნაწილს. უკან დასაბრუნებლად ერთი წამით დააფარე ხელი.",
      "turnOff": "გამორთვა",
      "addIngredientsToShoppingList": "საყიდლების სიაში",
      "tickWhatYouHave": "მონიშნე, რაც უკვე გაქვს",
      "addNItems": "{n} პროდუქტის დამატება",
      "deselectAll": "მონიშვნის მოხსნა",
      "photosReorderHint": "ფოტოს მოსაჭრელად შეეხე მას. ადგილის შესაცვლელად დააჭირე 1-2 წამით და სასურველ ადგილას გადაიტანე.",
      "photosDropHint": "გაუშვი სასურველ ადგილას · პირველ ადგილზე — გარეკანი",
      "photosSkippedLimit": "{n} ფოტო არ დაემატა — მაქსიმუმ {max}",
      "photosSkippedTooLarge": "{n} ფოტო ძალიან დიდი იყო და გამოტოვებულია",
      "processingPhotos": "ფოტოების დამუშავება…",
      "moveEarlier": "წინ გადატანა",
      "moveLater": "უკან გადატანა",
      "makeCover": "გარეკანად დაყენება",
      "photoLabel": "ფოტო {n}",
      "titleHint": "მაგ. აჭარული ხაჭაპური",
      "descriptionHint": "რით არის ეს კერძი გამორჩეული?",
      "cookingTime": "მომზადების დრო",
      "minutesShort": "წუთი",
      "minHint": "მინ.",
      "maxHint": "მაქს.",
      "increaseValue": "{field}: მომატება",
      "decreaseValue": "{field}: დაკლება",
      "addTagChip": "თეგი",
      "tagsHint": "კატეგორია, დიეტა ან საკუთარი",
      "tagSearchHint": "მოძებნე ან დაამატე საკუთარი",
      "tagCategory": "კატეგორია",
      "customTags": "საკუთარი",
      "tagsDone": "მზადაა · {n}",
      "removeTag": "{tag}: წაშლა",
      "addIngredient": "ინგრედიენტის დამატება",
      "nIngredients": "{n} ინგრედიენტი",
      "amountHint": "რაოდ.",
      "otherUnit": "სხვა",
      "addStep": "ნაბიჯის დამატება",
      "nSteps": "{n} ნაბიჯი",
      "dragToReorder": "გადაათრიე რიგის შესაცვლელად",
      "requiredProgress": "{done} / {total} სავალდებულო",
      "readyToPublish": "მზადაა გამოსაქვეყნებლად",
      "preview": "გადახედვა",
      "previewSubtitle": "ასე დაინახავენ სხვები",
      "publish": "გამოქვეყნება",
      "edit": "რედაქტირება",
      // Nutrition
      "nutritionFacts": "კვებითი ღირებულება",
      "calories": "კალორია",
      "protein": "ცილა",
      "fat": "ცხიმი",
      "carbs": "ნახშირწყალი",
      "sugar": "შაქარი",
      "kcal": "კკალ",
      "gram": "გ",
      "nutritionPartialNote": "{matched}/{total} ინგრედიენტის მიხედვით",
      "nutritionUnavailable": "კვებითი მონაცემები მიუწვდომელია",
      "nutritionNotFound": "მონაცემები მიუწვდომელია",
      "nutritionNotFoundTooltip": "ამ ინგრედიენტის კვებითი მაჩვენებლები USDA-ს მონაცემთა ბაზაში ვერ მოიძებნა",
      "nutritionNoAmount": "რეცეპტში ზუსტი რაოდენობა არ არის მითითებული",
      "perIngredient": "ინგრედიენტების მიხედვით",

      // Delete account
      "deleteAccount": "ანგარიშის წაშლა",
      "deleteAccountWarning": "ეს სამუდამოდ წაშლის შენს ანგარიშს და ყველა მონაცემს. ამ მოქმედებას ვერ გააუქმებ.",
      "deleteAccountConfirmTitle": "დარწმუნებული ხარ?",
      "deleteAccountTypeDelete": "დასადასტურებლად ჩაწერე \"DELETE\"",
      "accountDeletedSuccessfully": "ანგარიში წარმატებით წაიშალა",

      // Block / unblock
      "blockUser": "მომხმარებლის დაბლოკვა",
      "unblockUser": "მომხმარებლის განბლოკვა",
      "blockUserConfirm": "დარწმუნებული ხარ, რომ გინდა @{username}-ის დაბლოკვა?",
      "userBlocked": "მომხმარებელი დაიბლოკა",
      "userUnblocked": "მომხმარებელი განიბლოკა",

      // Cook streak
      "madeIt": "მოვამზადე! 🔥",
      "streakFirstDay": "სერიის დასაწყისი!",
      "streakNDays": "{n}-დღიანი სერია!",
      "streakRecord": "რეკორდი! 🏆",
      "streakClose": "დახურვა",
      "alreadyCookedToday": "დღეს მომზადებული ✓",

      // Guest mode / account prompts
      "authPromptTitleSave": "შექმენი ანგარიში რეცეპტების შესანახად",
      "authPromptTitleLike": "შექმენი ანგარიში რეცეპტების მოსაწონებლად",
      "authPromptTitleCook": "შექმენი ანგარიში მომზადებული კერძების აღსარიცხად",
      "authPromptTitleCollections": "შექმენი ანგარიში კოლექციების შესაქმნელად",
      "authPromptTitleShoppingList": "შექმენი ანგარიში საყიდლების სიის გამოსაყენებლად",
      "authPromptTitleShare": "შექმენი ანგარიში რეცეპტების გასაზიარებლად",
      "authPromptTitleReport": "შექმენი ანგარიში კონტენტის დასარეპორტებლად",
      "authPromptTitleBlock": "შექმენი ანგარიში მომხმარებლების დასაბლოკად",
      "authPromptTitleNotifications": "შექმენი ანგარიში შეტყობინებების მისაღებად",
      "authPromptTitleFollowing": "შექმენი ანგარიში გამოწერილი მზარეულების რეცეპტების სანახავად",
      "authPromptTitleComment": "შექმენი ანგარიში კომენტარის დასაწერად",
      "authPromptTitleFollow": "შექმენი ანგარიში მზარეულების გამოსაწერად",
      "authPromptTitleCreate": "შექმენი ანგარიში საკუთარი რეცეპტების გამოსაქვეყნებლად",
      "authPromptTitleGeneric": "დარეგისტრირდი ან შედი",
      "authPromptBody": "ეს უფასოა და რამდენიმე წამი დაგჭირდება.",
      "authPromptVerifyNote": "ელფოსტის დასადასტურებლად 6-ნიშნა კოდს გამოგიგზავნით.",
      "authPromptSignUpEmail": "რეგისტრაცია ელფოსტით",
      "authPromptLogIn": "უკვე მაქვს ანგარიში",
      "notNow": "ახლა არა",
      "welcomeBackTitle": "კარგია, რომ დაბრუნდი!",
      "welcomeBackBody": "სესია დასრულდა. შენახული რეცეპტების სანახავად ხელახლა შედი.",
      "guestDrawerTitle": "შემოგვიერთდი Yummy-ში",
      "guestDrawerBody": "შეინახე რეცეპტები, გამოიწერე მზარეულები და გააზიარე შენი.",
      "guestSignUpOrLogIn": "რეგისტრაცია ან შესვლა",
      "guestNotificationsTitle": "იყავი საქმის კურსში",
      "guestNotificationsBody": "შექმენი ანგარიში და შეტყობინებას მიიღებ, როცა შენს რეცეპტებს მოიწონებენ ან კომენტარს დაწერენ.",

      // Pantry search notices
      "pantryRelaxedNotice": "{n}%-იან დამთხვევას რეცეპტი ვერ აღწევს — გაჩვენებთ ყველაზე ახლოს მყოფებს",
      "pantryCorrection": "„{from}“-ის ნაცვლად მოიძებნა „{to}“",
      "pantryStaples": "ალბათ გაქვს: {list}",
      "pantryTipTitle": "დაწერე, რა გაქვს",
      "pantryTipDescription": "დაწერე ინგრედიენტი და დააჭირე +-ს. რამდენიმეს ერთად თუ წერ, მძიმით გამოყავი: ხახვი, პომიდორი",
      "searchByName": "სახელით",
      "searchByIngredients": "ინგრედიენტებით",
      "searchNameHint": "მაგ.: ხაჭაპური, საცივი",
      "searchNoticeTitle": "ეს სახლში გაქვს?",
      "searchNoticeDescription": "გაჩვენებთ, რისი მომზადება შეგიძლია და რა გაკლია.",
      "searchNoticeAction": "მოძებნე ინგრედიენტებით",
      "pantryYouHave": "გაქვს",
      "pantryChange": "შეცვლა",
      "pantryGuideTitle": "რა გაქვს სახლში?",
      "pantrySeparated": "ინგრედიენტები ცალ-ცალკე მოვძებნეთ",
      "pantrySeeRecipe": "ნახე რეცეპტი",
      "pantryUnmatched": "„{entry}“ ინგრედიენტებში ვერ ვიპოვეთ.",
      "pantryUnmatchedDish": "„{entry}“ ინგრედიენტებში ვერ ვიპოვეთ, მაგრამ ასეთი რეცეპტი გვაქვს.",
      "pantryQuickPicks": "კვერცხი,ყველი,ფქვილი,კარტოფილი,ხახვი,პომიდორი,კარაქი,რძე,ქათამი,ნიორი,ბრინჯი,ლობიო",
    },
  };
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales.contains(locale);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
