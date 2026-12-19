import "package:flutter/material.dart";

import "../localization/app_localizations.dart";
import "../theme/app_tokens.dart";
import "../widgets/common/token_widgets.dart";

/// The tour's first step: pick what you have at home. Pops the picked
/// ingredients, or null when skipped.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  /// With fewer, recipes that match well are rare. Asked for, not required.
  static const int _enough = 4;

  final Set<String> _picked = {};

  void _toggle(String ingredient) {
    setState(() {
      if (!_picked.remove(ingredient)) _picked.add(ingredient);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final l = AppLocalizations.of(context);
    // On a short phone the ingredients need the icon's space.
    final showIcon = MediaQuery.sizeOf(context).height >= 760;

    return Scaffold(
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l?.skip ?? "Skip", style: TextStyle(color: t.ink2)),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      if (showIcon) ...[
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(color: t.soft, borderRadius: BorderRadius.circular(16)),
                          child: Icon(Icons.kitchen_outlined, color: t.brandInk, size: 30),
                        ),
                        const SizedBox(height: 20),
                      ],
                      Text(
                        l?.tourWelcomeTitle ?? "Welcome to Yummy!",
                        style: TextStyle(fontSize: 26, height: 1.25, fontWeight: FontWeight.w800, color: t.ink),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l?.tourPickIngredients ??
                            "What do you have at home? Pick at least four and we'll show you what you can cook.",
                        style: TextStyle(fontSize: 16, height: 1.45, color: t.ink2),
                      ),
                      const SizedBox(height: 24),
                      IngredientPicks(selected: _picked, onToggle: _toggle),
                    ],
                  ),
                ),
              ),
              if (_picked.isNotEmpty && _picked.length < _enough)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    l?.tourPickMore(_enough - _picked.length) ??
                        "Pick ${_enough - _picked.length} more for better matches",
                    style: TextStyle(fontSize: 14, height: 1.4, color: t.ink2),
                  ),
                ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: _picked.isEmpty ? null : () => Navigator.of(context).pop(_picked.toList()),
                  child: Text(l?.tourShowRecipes ?? "Show recipes", style: const TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Common ingredients as chips to tap on and off, also shown on the pantry
/// search's green panel ([onSoft]).
class IngredientPicks extends StatelessWidget {
  const IngredientPicks({super.key, required this.selected, required this.onToggle, this.onSoft = false});

  final Iterable<String> selected;
  final ValueChanged<String> onToggle;
  final bool onSoft;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 2,
      children: [
        for (final ingredient in AppLocalizations.of(context)?.pantryQuickPicks ?? const <String>[])
          TokenChip(
            label: ingredient,
            icon: selected.contains(ingredient) ? Icons.check_rounded : Icons.add_rounded,
            selected: selected.contains(ingredient),
            onSoft: onSoft,
            onTap: () => onToggle(ingredient),
          ),
      ],
    );
  }
}
