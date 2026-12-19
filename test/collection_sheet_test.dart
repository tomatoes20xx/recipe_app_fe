import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http/http.dart" as http;
import "package:http/testing.dart";
import "package:recipe_app_fe/api/api_client.dart";
import "package:recipe_app_fe/auth/token_storage.dart";
import "package:recipe_app_fe/collections/add_to_collection_bottom_sheet.dart";
import "package:recipe_app_fe/theme/app_theme.dart";

/// The sheet behind a long press on the bookmark.
void main() {
  late List<String> calls;
  CollectionSheetResult? result;

  Future<void> open(WidgetTester tester, {required bool isBookmarked, String? inCollection}) async {
    FlutterSecureStorage.setMockInitialValues({});
    calls = [];
    result = null;
    final apiClient = ApiClient(
      tokenStorage: TokenStorage(),
      client: MockClient((request) async {
        final path = request.url.path;
        if (request.method != "GET") {
          calls.add("${request.method} $path");
          return http.Response("", 204);
        }
        final body = path == "/collections"
            ? {
                "items": [
                  {"id": "c1", "name": "Soups", "recipe_count": 0, "created_at": "2026-12-19T10:00:00Z", "updated_at": "2026-12-19T10:00:00Z"},
                ],
              }
            : {
                "collection": inCollection == null ? null : {"collection_id": inCollection, "collection_name": "Soups"},
              };
        return http.Response(jsonEncode(body), 200, headers: {"content-type": "application/json"});
      }),
    );
    await tester.pumpWidget(MaterialApp(
      theme: buildAppTheme(Brightness.light),
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () async => result = await showAddToCollectionBottomSheet(
              context: context,
              apiClient: apiClient,
              recipeId: "r1",
              isBookmarked: isBookmarked,
            ),
            child: const Text("open"),
          ),
        ),
      ),
    ));
    await tester.tap(find.text("open"));
    await tester.pumpAndSettle();
  }

  /// Lets the message at the bottom run out its timer.
  Future<void> settleMessage(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  }

  testWidgets("an unsaved recipe isn't shown as saved, and can be saved", (tester) async {
    await open(tester, isBookmarked: false);
    expect(find.byIcon(Icons.check_circle), findsNothing);
    expect(find.text("Remove bookmark"), findsNothing);

    await tester.tap(find.text("Regular bookmarks"));
    await tester.pumpAndSettle();
    expect(calls, ["PUT /recipes/r1/bookmark"]);
    expect(find.text("Remove bookmark"), findsOneWidget);

    await settleMessage(tester);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(result?.changed, isTrue);
    expect(result?.isBookmarked, isTrue);
  });

  testWidgets("“Remove bookmark” unsaves a recipe without a collection", (tester) async {
    await open(tester, isBookmarked: true);
    await tester.tap(find.text("Remove bookmark"));
    await tester.pumpAndSettle();
    expect(calls, ["DELETE /recipes/r1/bookmark"]);
    expect(result?.changed, isTrue);
    expect(result?.isBookmarked, isFalse);
    await settleMessage(tester);
  });

  testWidgets("“Remove bookmark” unsaves a recipe in a collection", (tester) async {
    await open(tester, isBookmarked: true, inCollection: "c1");
    await tester.tap(find.text("Remove bookmark"));
    await tester.pumpAndSettle();
    expect(calls, ["DELETE /collections/c1/recipes/r1"]);
    expect(result?.isBookmarked, isFalse);
    await settleMessage(tester);
  });

  testWidgets("closing the sheet changes nothing", (tester) async {
    await open(tester, isBookmarked: false);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(calls, isEmpty);
    expect(result?.changed, isFalse);
  });
}
