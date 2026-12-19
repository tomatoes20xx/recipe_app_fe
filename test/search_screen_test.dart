import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter_localizations/flutter_localizations.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http/http.dart" as http;
import "package:http/testing.dart";
import "package:recipe_app_fe/api/api_client.dart";
import "package:recipe_app_fe/auth/token_storage.dart";
import "package:recipe_app_fe/localization/app_localizations.dart";
import "package:recipe_app_fe/screens/search_screen.dart";
import "package:recipe_app_fe/shopping/shopping_list_controller.dart";
import "package:recipe_app_fe/theme/app_theme.dart";

/// The switch between searching by name and by ingredients, and the notice that
/// leads from one to the other.
void main() {
  late List<Uri> searches;
  late ValueNotifier<int> focusRequests;

  /// [ingredients] is what the backend finds in the query; null is an older
  /// backend, which doesn't send the field.
  Future<void> pump(WidgetTester tester, {List<String>? ingredients = const []}) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    FlutterSecureStorage.setMockInitialValues({"pantry_tip_seen": "true"});
    searches = [];
    focusRequests = ValueNotifier(0);
    final apiClient = ApiClient(
      tokenStorage: TokenStorage(),
      client: MockClient((request) async {
        if (request.url.path != "/search") return http.Response("{}", 200);
        searches.add(request.url);
        return http.Response(
          jsonEncode({
            "results": {
              "recipes": {
                "items": [],
                "nextCursor": null,
                "hasMore": false,
                "meta": {"correctedQuery": null, "relaxed": false, "ingredients": ?ingredients},
              },
            },
          }),
          200,
          headers: {"content-type": "application/json; charset=utf-8"},
        );
      }),
    );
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
      home: SearchScreen(
        apiClient: apiClient,
        shoppingListController: ShoppingListController(),
        focusRequests: focusRequests,
      ),
    ));
    await tester.pumpAndSettle();
  }

  Finder nameBox() => find.widgetWithText(TextField, "მაგ.: ხაჭაპური, საცივი");

  Future<void> searchByName(WidgetTester tester, String query) async {
    await tester.enterText(nameBox(), query);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
  }

  Future<void> flip(WidgetTester tester) async {
    await tester.tap(find.text("ინგრედიენტებით"));
    await tester.pumpAndSettle();
  }

  testWidgets("a list of ingredients offers the search by ingredients, also when nothing was found", (tester) async {
    await pump(tester, ingredients: ["კარტოფილი", "ხახვი"]);
    await searchByName(tester, "კარტოფილი, ხახვი");
    expect(find.text("ეს სახლში გაქვს?"), findsOneWidget);
    expect(find.text("შედეგები არ მოიძებნა"), findsOneWidget);

    await tester.tap(find.text("მოძებნე ინგრედიენტებით"));
    await tester.pumpAndSettle();
    expect(searches.last.queryParameters["have_ingredients"], "კარტოფილი,ხახვი");
    expect(find.text("შეცვლა"), findsWidgets);
  });

  testWidgets("no notice for a dish, one ingredient or an older backend", (tester) async {
    for (final ingredients in [<String>[], ["კარტოფილი"], null]) {
      await pump(tester, ingredients: ingredients);
      await searchByName(tester, "კარტოფილი");
      expect(searches, hasLength(1));
      expect(find.text("ეს სახლში გაქვს?"), findsNothing);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets("flipping the switch brings the ingredients along once, without searching", (tester) async {
    await pump(tester, ingredients: ["ოხრახუში"]);
    await searchByName(tester, "ოხრახუში");
    await flip(tester);
    expect(searches, hasLength(1));
    // Removed here, it stays removed.
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text("სახელით"));
    await tester.pumpAndSettle();
    await flip(tester);
    expect(find.byIcon(Icons.close_rounded), findsNothing);
  });

  testWidgets("the switch can be flipped back halfway through its animation", (tester) async {
    await pump(tester);
    await tester.tap(find.text("ინგრედიენტებით"));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    await tester.tap(find.text("სახელით"));
    await tester.pumpAndSettle();
    expect(nameBox().hitTestable(), findsOneWidget);
    expect(find.text("რა გაქვს სახლში?"), findsNothing);
  });

  testWidgets("“Find people” focuses the search box from the ingredients side", (tester) async {
    await pump(tester);
    await flip(tester);
    focusRequests.value++;
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(nameBox()).focusNode!.hasFocus, isTrue);
  });

  testWidgets("Back on the ingredients side returns to the name side", (tester) async {
    await pump(tester);
    await flip(tester);
    expect(nameBox(), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(nameBox(), findsOneWidget);
  });
}
