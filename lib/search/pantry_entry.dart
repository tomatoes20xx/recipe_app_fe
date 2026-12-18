/// Splits what the user typed in "Cook with what you have" into single
/// ingredients: "ხახვი, პომიდორი", "ხახვი და პომიდორი" and one per line all
/// become two chips.
///
/// Spaces don't split here, because "მწვანე ხახვი" is one ingredient. The
/// backend knows the ingredient names, splits "ჭარხალი ხახვი კარტოფილი" when
/// it searches, and sends the entries back ([SearchResponse.entries]). Its
/// rules for separators are the same (recipe_app_be pantry-entries.ts).
List<String> splitPantryEntry(String input) {
  final out = <String>[];
  for (final part in input.toLowerCase().split(_separators)) {
    final words = part.split(RegExp(r"\s+")).where((w) => w.isNotEmpty).toList();
    var entry = <String>[];
    for (var i = 0; i < words.length; i++) {
      // "საქონლისა და ღორის ხორცი" is one name: a genitive belongs to what
      // follows და.
      final insideName = entry.isNotEmpty && _genitive.hasMatch(entry.last) && i + 1 < words.length;
      if (_conjunctions.contains(words[i]) && !insideName) {
        if (entry.isNotEmpty) out.add(entry.join(" "));
        entry = [];
      } else {
        entry.add(words[i]);
      }
    }
    if (entry.isNotEmpty) out.add(entry.join(" "));
  }
  return out;
}

/// Full stops and slashes only count after a whole word ("0.5 კგ. ხორცი",
/// "1 ჩ/კ შაქარი" stay whole); a dash needs spaces around it.
final _separators = RegExp(
  r",(?!\d)|[;+&|•\n\r]|(?<=\p{L}{3}\s*)/|(?<=\p{L}{3})\.(?=\s|$)|\s[-–—]\s",
  unicode: true,
);
const _conjunctions = {"და", "ან", "and", "or", "da"};
final _genitive = RegExp(r"ს$|[აეიოუ]სა$", unicode: true);
