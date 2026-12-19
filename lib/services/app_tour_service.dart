import "dart:io";

import "package:flutter/material.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:tutorial_coach_mark/tutorial_coach_mark.dart";

import "../localization/app_localizations.dart";
import "../theme/app_tokens.dart";
import "../widgets/att_permission_sheet.dart";

/// What the first-launch tour has shown on this device, and its tip bubbles.
///
/// The tour itself runs in the shell (FeedShellScreen): the welcome screen
/// asks what the user has at home, the pantry search opens with real recipes
/// for it and a tip on how to read them, and a last tip shows where to find it
/// again.
class AppTourService {
  static const _storage = FlutterSecureStorage();

  /// Device-wide, so guests get the tour (and the ATT sheet after it) on
  /// first launch and don't see it again after signing up.
  static const _key = 'app_tour_completed';

  /// Before guest mode the flag was per user: `app_tour_completed_<userId>`.
  static const _legacyKeyPrefix = 'app_tour_completed_';

  static const _pantryTipKey = 'pantry_tip_seen';
  static const _attPendingKey = 'att_sheet_pending';

  /// Check if the tour has been completed on this device
  static Future<bool> hasTourCompleted() async {
    if (await _storage.read(key: _key) == 'true') return true;
    final all = await _storage.readAll();
    final legacyDone = all.entries.any(
      (e) => e.key.startsWith(_legacyKeyPrefix) && e.value == 'true',
    );
    if (legacyDone) await _storage.write(key: _key, value: 'true');
    return legacyDone;
  }

  /// Call once the welcome screen is answered, so closing the app later in
  /// the tour doesn't bring it back. The first time, this device still owes
  /// the iOS tracking sheet that ends the tour (see [showPendingAttSheet]).
  static Future<void> markTourCompleted() async {
    if (await hasTourCompleted()) return;
    if (Platform.isIOS) await _storage.write(key: _attPendingKey, value: 'true');
    await _storage.write(key: _key, value: 'true');
  }

  /// Shows the iOS tracking sheet if a finished or interrupted tour still
  /// owes it. Does nothing on Android.
  static Future<void> showPendingAttSheet(BuildContext context) async {
    if (!Platform.isIOS || await _storage.read(key: _attPendingKey) != 'true') return;
    // Lets the tip or page above finish closing before the sheet appears.
    await Future.delayed(const Duration(milliseconds: 300));
    if (!context.mounted) return;
    showAttPermissionSheet(context);
    await _storage.delete(key: _attPendingKey);
  }

  /// The tip on the pantry input is shown once, the first time someone opens
  /// the screen. The tour has its own tip there and counts as having seen it.
  static Future<bool> hasSeenPantryTip() async => await _storage.read(key: _pantryTipKey) == 'true';

  static Future<void> markPantryTipSeen() => _storage.write(key: _pantryTipKey, value: 'true');

  /// Points at [target] with a short explanation. "Got it" or a tap anywhere
  /// outside the bubble calls [onDone]; [onSkip] adds a "Skip" button.
  ///
  /// The bubble goes below [target], or above it when it wouldn't fit there.
  ///
  /// The tip is an overlay, not a route: a page that can close while it shows
  /// has to close it first (`finish()`).
  static TutorialCoachMark showTip(
    BuildContext context, {
    required GlobalKey target,
    required String title,
    required String description,
    required VoidCallback onDone,
    VoidCallback? onSkip,
  }) {
    const bubbleHeight = 240.0;
    final box = target.currentContext!.findRenderObject()! as RenderBox;
    final above = box.localToGlobal(Offset.zero).dy;
    final below = MediaQuery.sizeOf(context).height - above - box.size.height;
    final tip = TutorialCoachMark(
      targets: [
        TargetFocus(
          identify: title,
          keyTarget: target,
          shape: ShapeLightFocus.RRect,
          radius: 18,
          enableOverlayTab: true,
          contents: [
            TargetContent(
              align: below < bubbleHeight && above > below ? ContentAlign.top : ContentAlign.bottom,
              builder: (context, controller) => _TipCard(
                title: title,
                description: description,
                onDone: controller.next,
                onSkip: onSkip == null ? null : controller.skip,
              ),
            ),
          ],
        ),
      ],
      opacityShadow: 0.7,
      paddingFocus: 6,
      hideSkip: true, // the card has its own
      focusAnimationDuration: const Duration(milliseconds: 350),
      unFocusAnimationDuration: const Duration(milliseconds: 250),
      pulseEnable: false,
      onFinish: onDone,
      onSkip: () {
        onSkip?.call();
        return true;
      },
    );
    tip.show(context: context);
    return tip;
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({
    required this.title,
    required this.description,
    required this.onDone,
    required this.onSkip,
  });

  final String title;
  final String description;
  final VoidCallback onDone;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final l = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 12, 8),
      decoration: BoxDecoration(
        color: t.sheet,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: t.line),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: t.brandInk)),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Text(description, style: TextStyle(fontSize: 15, height: 1.45, color: t.ink)),
          ),
          const SizedBox(height: 4),
          OverflowBar(
            alignment: MainAxisAlignment.end,
            overflowAlignment: OverflowBarAlignment.end,
            children: [
              if (onSkip != null)
                TextButton(
                  onPressed: onSkip,
                  child: Text(l?.skip ?? "Skip", style: TextStyle(color: t.ink2)),
                ),
              TextButton(
                onPressed: onDone,
                child: Text(l?.gotIt ?? "Got it", style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
