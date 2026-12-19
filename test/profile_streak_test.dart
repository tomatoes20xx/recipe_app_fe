import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter_localizations/flutter_localizations.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http/http.dart" as http;
import "package:http/testing.dart";
import "package:recipe_app_fe/api/api_client.dart";
import "package:recipe_app_fe/auth/auth_api.dart";
import "package:recipe_app_fe/auth/auth_controller.dart";
import "package:recipe_app_fe/auth/token_storage.dart";
import "package:recipe_app_fe/feed/feed_view_controller.dart";
import "package:recipe_app_fe/localization/app_localizations.dart";
import "package:recipe_app_fe/localization/language_controller.dart";
import "package:recipe_app_fe/screens/profile_tab_screen.dart";
import "package:recipe_app_fe/shopping/shopping_list_controller.dart";
import "package:recipe_app_fe/theme/app_theme.dart";
import "package:recipe_app_fe/theme/theme_controller.dart";
import "package:recipe_app_fe/users/streak_controller.dart";
import "package:recipe_app_fe/users/user_api.dart";
import "package:shared_preferences/shared_preferences.dart";

/// The streak card on the profile.
void main() {
  Future<void> pump(WidgetTester tester, {required int streak, String? lastCookDay}) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    final tokenStorage = TokenStorage();
    final apiClient = ApiClient(
      tokenStorage: tokenStorage,
      client: MockClient((request) async {
        final body = request.url.path == "/users/me/streak"
            ? {"current_streak": streak, "longest_streak": 5, "today": "2026-12-19", "last_cook_day": lastCookDay}
            : {};
        return http.Response(jsonEncode(body), 200, headers: {"content-type": "application/json"});
      }),
    );
    final auth = AuthController(authApi: AuthApi(apiClient), tokenStorage: tokenStorage)..token = "t";
    final streakController = StreakController(userApi: UserApi(apiClient));
    await streakController.load();
    await tester.pumpWidget(MaterialApp(
      locale: const Locale("ka"),
      supportedLocales: const [Locale("en"), Locale("ka")],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: buildAppTheme(Brightness.light),
      home: Scaffold(
        body: ProfileTabScreen(
          auth: auth,
          apiClient: apiClient,
          themeController: ThemeController(),
          languageController: LanguageController(),
          feedViewController: FeedViewController(),
          shoppingListController: ShoppingListController(),
          streakController: streakController,
          isActive: false,
        ),
      ),
    ));
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets("without a streak the card says how to start one", (tester) async {
    await pump(tester, streak: 0);
    expect(find.text("დაიწყე სერია"), findsOneWidget);
    expect(find.textContaining("ზედიზედ რამდენი დღე ამზადებ"), findsOneWidget);
    expect(find.textContaining("0-დღიანი"), findsNothing);
  });

  testWidgets("a streak not continued today still asks to keep it going", (tester) async {
    await pump(tester, streak: 2, lastCookDay: "2026-12-18");
    expect(find.text("2-დღიანი სერია"), findsOneWidget);
    expect(find.text("გააგრძელე სერია დღესაც"), findsOneWidget);
  });
}
