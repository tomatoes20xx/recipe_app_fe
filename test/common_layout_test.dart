import "package:flutter/material.dart";
import "package:flutter/rendering.dart";
import "package:flutter_test/flutter_test.dart";
import "package:recipe_app_fe/screens/welcome_screen.dart";
import "package:recipe_app_fe/theme/app_theme.dart";
import "package:recipe_app_fe/utils/error_utils.dart";
import "package:recipe_app_fe/widgets/empty_state_widget.dart";

/// Messages, empty screens and the welcome screen on phones of all sizes.
void main() {
  Future<void> pump(WidgetTester tester, Widget home, {Size size = const Size(360, 800), Brightness? brightness}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(theme: buildAppTheme(brightness ?? Brightness.light), home: home));
  }

  for (final brightness in Brightness.values) {
    testWidgets("success and error messages are white in ${brightness.name} mode", (tester) async {
      final shows = <String, void Function(BuildContext)>{
        "Saved": (c) => ErrorUtils.showSuccess(c, "Saved"),
        "Failed": (c) => ErrorUtils.showError(c, "Failed"),
        "Added": (c) => ErrorUtils.showSnackBar(c, "Added", icon: Icons.check, backgroundColor: Colors.green),
      };
      await pump(
        tester,
        Scaffold(
          body: Builder(
            builder: (context) => Column(
              children: [
                for (final e in shows.entries) TextButton(onPressed: () => e.value(context), child: Text("show ${e.key}")),
              ],
            ),
          ),
        ),
        brightness: brightness,
      );
      for (final message in shows.keys) {
        await tester.tap(find.text("show $message"));
        await tester.pumpAndSettle();
        expect(tester.renderObject<RenderParagraph>(find.text(message)).text.style?.color, Colors.white);
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();
      }
    });
  }

  testWidgets("a long empty-screen text keeps clear of the edges", (tester) async {
    final text = "Nothing here yet " * 12;
    await pump(tester, Scaffold(body: EmptyStateWidget(icon: Icons.inbox, title: "Empty", description: text)));
    final box = tester.getRect(find.text(text));
    expect(box.left, greaterThanOrEqualTo(24));
    expect(box.right, lessThanOrEqualTo(360 - 24));
  });

  testWidgets("the welcome screen drops its icon on a short phone", (tester) async {
    await pump(tester, const WelcomeScreen());
    expect(find.byIcon(Icons.kitchen_outlined), findsOneWidget);
    await pump(tester, const WelcomeScreen(), size: const Size(360, 640));
    expect(find.byIcon(Icons.kitchen_outlined), findsNothing);
  });
}
