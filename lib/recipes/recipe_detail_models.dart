double? _asDouble(dynamic v) {
  if (v == null) return null;
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v);
  return null;
}

int _asInt(dynamic v, {int fallback = 0}) {
  if (v == null) return fallback;
  if (v is int) return v;
  if (v is num) return v.toInt();
  if (v is String) return int.tryParse(v) ?? fallback;
  return fallback;
}

class RecipeImage {
  final String id;
  final String url;
  final int width;
  final int height;
  final int sortOrder;

  RecipeImage({
    required this.id,
    required this.url,
    required this.width,
    required this.height,
    required this.sortOrder,
  });

  factory RecipeImage.fromJson(Map<String, dynamic> json) {
    return RecipeImage(
      id: json["id"].toString(),
      url: json["url"].toString(),
      width: (json["width"] ?? 0) as int,
      height: (json["height"] ?? 0) as int,
      sortOrder: (json["sort_order"] ?? 0) as int,
    );
  }
}

class LikedByUser {
  final String userId;
  final String username;
  final String? displayName;
  final String? avatarUrl;
  final DateTime likedAt;

  LikedByUser({
    required this.userId,
    required this.username,
    this.displayName,
    this.avatarUrl,
    required this.likedAt,
  });

  factory LikedByUser.fromJson(Map<String, dynamic> json) {
    return LikedByUser(
      userId: json["userId"].toString(),
      username: json["username"].toString(),
      displayName: json["displayName"]?.toString(),
      avatarUrl: json["avatarUrl"]?.toString(),
      likedAt: DateTime.parse(json["likedAt"].toString()),
    );
  }
}

class RecipeCounts {
  final int likes;
  final int comments;
  final int bookmarks;
  final int shares;

  RecipeCounts({required this.likes, required this.comments, required this.bookmarks, required this.shares});

  factory RecipeCounts.fromJson(Map<String, dynamic> json) {
    return RecipeCounts(
      likes: _asInt(json["likes"]),
      comments: _asInt(json["comments"]),
      bookmarks: _asInt(json["bookmarks"]),
      shares: _asInt(json["shares"]),
    );
  }
}

class RecipeIngredient {
  final String id;
  final String displayName;
  final String normalizedName;
  final double? quantity;
  final String? unit;
  final int sortOrder;

  RecipeIngredient({
    required this.id,
    required this.displayName,
    required this.normalizedName,
    required this.quantity,
    required this.unit,
    required this.sortOrder,
  });

  factory RecipeIngredient.fromJson(Map<String, dynamic> json) {
    return RecipeIngredient(
      id: json["id"].toString(),
      displayName: json["display_name"].toString(),
      normalizedName: json["normalized_name"].toString(),
      quantity: _asDouble(json["quantity"]),
      unit: json["unit"]?.toString(),
      sortOrder: _asInt(json["sort_order"]),
    );
  }
}

class NutritionIngredient {
  final String displayName;
  final String? englishName;
  final double? grams;
  final double? calories;
  final double? protein;
  final double? fat;
  final double? carbs;
  final double? sugar;
  final String status;

  NutritionIngredient({
    required this.displayName,
    this.englishName,
    this.grams,
    this.calories,
    this.protein,
    this.fat,
    this.carbs,
    this.sugar,
    required this.status,
  });

  /// We know the calories. Zero counts too: water, salt and soda have none.
  bool get isFound => status == 'ok';

  /// False for water, salt and soda, where a line of zeros says nothing.
  bool get hasNutrients =>
      (calories ?? 0) != 0 ||
      (protein ?? 0) != 0 ||
      (fat ?? 0) != 0 ||
      (carbs ?? 0) != 0 ||
      (sugar ?? 0) != 0;

  /// The recipe gives no exact amount ("to taste", "a pinch" or nothing), so
  /// there is nothing to count. Different from having no data for the food.
  bool get hasNoAmount => status == 'no_quantity';

  factory NutritionIngredient.fromJson(Map<String, dynamic> json) {
    return NutritionIngredient(
      displayName: json['display_name']?.toString() ?? '',
      englishName: json['english_name']?.toString(),
      grams: _asDouble(json['grams']),
      calories: _asDouble(json['calories']),
      protein: _asDouble(json['protein']),
      fat: _asDouble(json['fat']),
      carbs: _asDouble(json['carbs']),
      sugar: _asDouble(json['sugar']),
      status: json['status']?.toString() ?? 'unknown',
    );
  }
}

class RecipeNutrition {
  final double calories;
  final double protein;
  final double fat;
  final double carbs;
  final double sugar;
  final int matched;
  final int total;
  final List<NutritionIngredient> ingredients;

  RecipeNutrition({
    required this.calories,
    required this.protein,
    required this.fat,
    required this.carbs,
    required this.sugar,
    required this.matched,
    required this.total,
    required this.ingredients,
  });

  bool get isPartial => matched < total;

  factory RecipeNutrition.fromJson(Map<String, dynamic> json) {
    final totals = json['total'] as Map? ?? json;
    final coverage = json['coverage'] as Map?;
    final ingredientsRaw = (json['ingredients'] as List?) ?? [];
    return RecipeNutrition(
      calories: _asDouble(totals['calories']) ?? 0,
      protein: _asDouble(totals['protein']) ?? 0,
      fat: _asDouble(totals['fat']) ?? 0,
      carbs: _asDouble(totals['carbs']) ?? 0,
      sugar: _asDouble(totals['sugar']) ?? 0,
      matched: _asInt(coverage?['calculated_ingredients']),
      total: _asInt(coverage?['total_ingredients']),
      ingredients: ingredientsRaw
          .map((e) => NutritionIngredient.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }
}

class RecipeStep {
  final String id;
  final String instruction;
  final int sortOrder;

  RecipeStep({required this.id, required this.instruction, required this.sortOrder});

  factory RecipeStep.fromJson(Map<String, dynamic> json) {
    return RecipeStep(
      id: json["id"].toString(),
      instruction: json["instruction"].toString(),
      sortOrder: _asInt(json["sort_order"]),
    );
  }
}

class RecipeDetail {
  final String id;
  final String title;
  final String? description;
  final String? cuisine;
  final List<String> tags;
  final int? cookingTimeMin;
  final int? cookingTimeMax;
  final String? difficulty; // 'easy', 'medium', 'hard'
  final int? servingSize;
  final DateTime createdAt;
  final String authorUsername;
  final String? authorDisplayName;
  final String? authorAvatarUrl;

  final RecipeCounts counts;
  final List<RecipeIngredient> ingredients;
  final List<RecipeStep> steps;
  final List<RecipeImage> images;

  /// Whether the current viewer has liked this recipe (from API when loaded while logged in).
  final bool? viewerHasLiked;
  /// Whether the current viewer has bookmarked this recipe (from API when loaded while logged in).
  final bool? viewerHasBookmarked;
  /// List of users who liked this recipe (only present for recipe owners).
  final List<LikedByUser>? likedBy;
  /// Whether the current viewer has already cooked this recipe today.
  final bool cookedToday;

  RecipeDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.cuisine,
    required this.tags,
    this.cookingTimeMin,
    this.cookingTimeMax,
    this.difficulty,
    this.servingSize,
    required this.createdAt,
    required this.authorUsername,
    this.authorDisplayName,
    this.authorAvatarUrl,
    required this.counts,
    required this.ingredients,
    required this.steps,
    required this.images,
    this.viewerHasLiked,
    this.viewerHasBookmarked,
    this.likedBy,
    this.cookedToday = false,
  });

  factory RecipeDetail.fromJson(Map<String, dynamic> json) {
    final tagsRaw = (json["tags"] as List?) ?? const [];
    final countsRaw = Map<String, dynamic>.from(json["counts"] as Map);

    final ingredientsRaw = (json["ingredients"] as List?) ?? const [];
    final stepsRaw = (json["steps"] as List?) ?? const [];
    final imagesRaw = (json["images"] as List?) ?? [];
    final images = imagesRaw
        .map((e) => RecipeImage.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    final likedByRaw = (json["likedBy"] as List?) ?? [];
    final likedBy = likedByRaw.isNotEmpty
        ? likedByRaw
            .map((e) => LikedByUser.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList()
        : null;

    return RecipeDetail(
      id: json["id"].toString(),
      title: json["title"].toString(),
      description: json["description"]?.toString(),
      cuisine: json["cuisine"]?.toString(),
      tags: tagsRaw.map((e) => e.toString()).toList(),
      cookingTimeMin: json["cooking_time_min"] is int ? json["cooking_time_min"] as int : null,
      cookingTimeMax: json["cooking_time_max"] is int ? json["cooking_time_max"] as int : null,
      difficulty: json["difficulty"]?.toString(),
      servingSize: json["serving_size"] == null ? null : _asInt(json["serving_size"]),
      createdAt: DateTime.parse(json["created_at"].toString()),
      authorUsername: json["author_username"].toString(),
      authorDisplayName: json["author_display_name"]?.toString(),
      authorAvatarUrl: json["author_avatar_url"]?.toString(),
      counts: RecipeCounts.fromJson(countsRaw),
      ingredients: ingredientsRaw
          .map((e) => RecipeIngredient.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      steps: stepsRaw
          .map((e) => RecipeStep.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      images: images,
      viewerHasLiked: json["viewer_has_liked"] is bool ? json["viewer_has_liked"] as bool : null,
      viewerHasBookmarked: json["viewer_has_bookmarked"] is bool ? json["viewer_has_bookmarked"] as bool : null,
      likedBy: likedBy,
      cookedToday: json["cooked_today"] is bool ? json["cooked_today"] as bool : false,
    );
  }
}
