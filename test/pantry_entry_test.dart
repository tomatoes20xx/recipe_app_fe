import "package:flutter_test/flutter_test.dart";
import "package:recipe_app_fe/search/pantry_entry.dart";

// The separator cases of the backend's pantry-entries.test.ts.
void main() {
  test("real searches typed as one entry become one chip per ingredient", () {
    expect(splitPantryEntry(" პომიდვრის მწნილი და ლობიანი და საალათი"), ["პომიდვრის მწნილი", "ლობიანი", "საალათი"]);
    expect(splitPantryEntry("პომიდვრის მწნილი და მჭადი"), ["პომიდვრის მწნილი", "მჭადი"]);
    expect(splitPantryEntry("ხახვი და პომიდორი"), ["ხახვი", "პომიდორი"]);
  });

  test("separators", () {
    for (final s in [
      "ხახვი, მჭადი",
      "ხახვი,მჭადი",
      "ხახვი. მჭადი.",
      "ხახვი; მჭადი",
      "ხახვი + მჭადი",
      "ხახვი/მჭადი",
      "ხახვი\nმჭადი",
      "ხახვი - მჭადი",
      "ხახვი ან მჭადი",
      "და ხახვი და და მჭადი და",
    ]) {
      expect(splitPantryEntry(s), ["ხახვი", "მჭადი"], reason: s);
    }
    expect(splitPantryEntry("Onion and Tomato"), ["onion", "tomato"]);
    expect(splitPantryEntry(" , და "), isEmpty);
  });

  test("one ingredient stays whole; spaces are left to the backend", () {
    for (final s in [
      "მწვანე ხახვი",
      "0.5 კგ ხორცი",
      "0,5 კგ ხორცი",
      "2 კგ. კარტოფილი",
      "1 ჩ/კ შაქარი",
      "კოკა-კოლა",
      "დანდური",
      "საქონლისა და ღორის ხორცი",
      "პომიდვრისა და კიტრის სალათი",
      "ჭარხალი ხახვი კარტოფილი",
    ]) {
      expect(splitPantryEntry(s), [s]);
    }
    expect(splitPantryEntry("სალსა და ხახვი"), ["სალსა", "ხახვი"]);
  });
}
