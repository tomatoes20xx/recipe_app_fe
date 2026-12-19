import "../users/user_models.dart";
import "../utils/ui_utils.dart";

class IngredientMatch {
  final int percentage;
  final int matchedCount;
  final int totalCount;
  final List<String> matched;
  final List<String> missing;

  /// Lines left out of the percentage because everyone has them (salt,
  /// pepper, water, oil). Empty on backends older than 2026-11-01.
  final List<String> staples;

  IngredientMatch({
    required this.percentage,
    required this.matchedCount,
    required this.totalCount,
    required this.matched,
    required this.missing,
    this.staples = const [],
  });

  factory IngredientMatch.fromJson(Map<String, dynamic> json) {
    return IngredientMatch(
      percentage: json["percentage"] as int? ?? 0,
      matchedCount: json["matched_count"] as int? ?? 0,
      totalCount: json["total_count"] as int? ?? 0,
      matched: (json["matched"] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
      missing: (json["missing"] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
      staples: (json["staples"] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
    );
  }
}

class SearchResult {
  final String id;
  final String title;
  final int? cookingTimeMin;
  final int? cookingTimeMax;
  final String? difficulty;
  final DateTime createdAt;
  final String authorUsername;
  final String? authorDisplayName;
  final String? authorAvatarUrl;

  /// First photo, shown as the result's thumbnail. Null when the recipe has
  /// none, or the backend predates `image_url`.
  final String? imageUrl;
  final IngredientMatch? ingredientMatch;

  SearchResult({
    required this.id,
    required this.title,
    this.cookingTimeMin,
    this.cookingTimeMax,
    this.difficulty,
    required this.createdAt,
    required this.authorUsername,
    this.authorDisplayName,
    this.authorAvatarUrl,
    this.imageUrl,
    this.ingredientMatch,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    final authorAvatarUrl = normalizeAvatarUrl(json["author_avatar_url"]);

    final ingredientMatchData = json["ingredient_match"] as Map<String, dynamic>?;

    return SearchResult(
      id: json["id"].toString(),
      title: json["title"].toString(),
      cookingTimeMin: json["cooking_time_min"] is int ? json["cooking_time_min"] as int : null,
      cookingTimeMax: json["cooking_time_max"] is int ? json["cooking_time_max"] as int : null,
      difficulty: json["difficulty"]?.toString(),
      createdAt: DateTime.parse(json["created_at"].toString()),
      authorUsername: json["author_username"].toString(),
      authorDisplayName: json["author_display_name"]?.toString(),
      authorAvatarUrl: authorAvatarUrl,
      imageUrl: normalizeAvatarUrl(json["image_url"]),
      ingredientMatch: ingredientMatchData != null ? IngredientMatch.fromJson(ingredientMatchData) : null,
    );
  }
}

/// A pantry entry the backend corrected before searching ("ქატამი" → "ქათამი").
class SearchCorrection {
  final String from;
  final String to;

  SearchCorrection({required this.from, required this.to});
}

/// A pantry entry that no recipe uses as an ingredient.
class UnmatchedEntry {
  final String entry;

  /// Recipes are named that, so it is probably a dish ("ლობიანი").
  final bool hasRecipes;

  UnmatchedEntry({required this.entry, required this.hasRecipes});
}

class SearchResponse {
  final List<SearchResult> items;
  final String? nextCursor;

  /// Pantry search: nothing reached the threshold, so these are the closest
  /// recipes below it (only when the request sent relaxed=1).
  final bool relaxed;

  /// Pantry search: entries corrected for typos.
  final List<SearchCorrection> corrections;

  /// Pantry search: the entries as searched, one ingredient each ("ჭარხალი
  /// ხახვი" comes back as two). Empty on backends older than 2026-12-18.
  final List<String> entries;

  /// Pantry search, first page only.
  final List<UnmatchedEntry> unmatched;

  SearchResponse({
    required this.items,
    required this.nextCursor,
    this.relaxed = false,
    this.corrections = const [],
    this.entries = const [],
    this.unmatched = const [],
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    final rawItems = (json["items"] as List<dynamic>? ?? []);
    return SearchResponse(
      items: rawItems.map((e) => SearchResult.fromJson(Map<String, dynamic>.from(e))).toList(),
      nextCursor: json["nextCursor"]?.toString(),
    );
  }
}

class UnifiedSearchTypeResult<T> {
  final List<T> items;
  final String? nextCursor;
  final bool hasMore;

  /// Set when the backend corrected a typo in the query ("ხინკლი" → "ხინკალი").
  final String? correctedQuery;

  /// True when no recipe matched every word, so these are partial matches.
  final bool relaxed;

  /// The query's ingredients when it names nothing else ("კარტოფილი, ხახვი").
  /// Empty for dishes, and on backends older than 2026-12-19.
  final List<String> ingredients;

  UnifiedSearchTypeResult({
    required this.items,
    this.nextCursor,
    required this.hasMore,
    this.correctedQuery,
    this.relaxed = false,
    this.ingredients = const [],
  });
}

class UnifiedSearchResponse {
  final UnifiedSearchTypeResult<SearchResult> recipes;
  final UnifiedSearchTypeResult<UserSearchResult> users;

  UnifiedSearchResponse({
    required this.recipes,
    required this.users,
  });

  factory UnifiedSearchResponse.fromJson(Map<String, dynamic> json) {
    final results = json["results"] as Map<String, dynamic>;

    final recipesData = results["recipes"] as Map<String, dynamic>? ?? {};
    final usersData = results["users"] as Map<String, dynamic>? ?? {};
    // Older backends don't send meta.
    final recipesMeta = recipesData["meta"] as Map<String, dynamic>? ?? {};

    return UnifiedSearchResponse(
      recipes: UnifiedSearchTypeResult<SearchResult>(
        items: (recipesData["items"] as List<dynamic>? ?? [])
            .map((e) => SearchResult.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
        nextCursor: recipesData["nextCursor"]?.toString(),
        hasMore: recipesData["hasMore"] as bool? ?? false,
        correctedQuery: recipesMeta["correctedQuery"]?.toString(),
        relaxed: recipesMeta["relaxed"] as bool? ?? false,
        ingredients: (recipesMeta["ingredients"] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
      ),
      users: UnifiedSearchTypeResult<UserSearchResult>(
        items: (usersData["items"] as List<dynamic>? ?? [])
            .map((e) => UserSearchResult.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
        nextCursor: usersData["nextCursor"]?.toString(),
        hasMore: usersData["hasMore"] as bool? ?? false,
      ),
    );
  }
}
