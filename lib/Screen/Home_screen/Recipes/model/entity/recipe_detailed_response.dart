class RecipeDetailedResponse {
  bool? success;
  RecipeDetailed? data;

  RecipeDetailedResponse({this.success, this.data});

  RecipeDetailedResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? RecipeDetailed.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class RecipeDetailed {
  int? id;
  int? userId;
  String? name;
  String? slug;
  String? coverPhoto;
  int? dietCategory;
  int? portionQty;
  int? portionType;
  int? cuisineType;
  int? dishType;
  String? notes;
  String? recipeType;
  int? status;
  String? publishedDate;
  String? ipAddress;
  String? createdAt;
  String? updatedAt;
  String? language;
  String? description;
  List<Brands>? brands;
  CookingTime? cookingTime;
  List<Ingredient>? ingredient;
  List<RecipeStep>? recipeStep;
  List<String>? utensil;
  RecipeReaction? recipeReaction;
  CreatedBy? createdBy;
  List<String>? reaction;
  int? userView;
  Count? count;
  List<RecipesBrand>? recipesBrand;
  List<RecipesIngredients>? recipesIngredients;
  RecipesCookingTime? recipesCookingTime;
  List<RecipesSteps>? recipesSteps;
  bool? flag;

  RecipeDetailed(
      {this.id,
        this.userId,
        this.name,
        this.slug,
        this.coverPhoto,
        this.dietCategory,
        this.portionQty,
        this.portionType,
        this.cuisineType,
        this.dishType,
        this.notes,
        this.recipeType,
        this.status,
        this.publishedDate,
        this.ipAddress,
        this.createdAt,
        this.updatedAt,
        this.language,
        this.description,
        this.brands,
        this.cookingTime,
        this.ingredient,
        this.recipeStep,
        this.utensil,
        this.recipeReaction,
        this.createdBy,
        this.reaction,
        this.userView,
        this.count,
        this.recipesBrand,
        this.recipesIngredients,
        this.recipesCookingTime,
        this.recipesSteps,
        this.flag});

  RecipeDetailed.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    name = json['name'];
    slug = json['slug'];
    coverPhoto = json['cover_photo'];
    dietCategory = json['diet_category'];
    portionQty = json['portion_qty'];
    portionType = json['portion_type'];
    cuisineType = json['cuisine_type'];
    dishType = json['dish_type'];
    notes = json['notes'];
    recipeType = json['recipe_type'];
    status = json['status'];
    publishedDate = json['published_date'];
    ipAddress = json['ip_address'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    language = json['language'];
    description = json['description'];
    if (json['brands'] != null) {
      brands = <Brands>[];
      json['brands'].forEach((v) {
        brands!.add(Brands.fromJson(v));
      });
    }
    cookingTime = json['cookingTime'] != null
        ? CookingTime.fromJson(json['cookingTime'])
        : null;
    if (json['ingredient'] != null) {
      ingredient = <Ingredient>[];
      json['ingredient'].forEach((v) {
        ingredient!.add(Ingredient.fromJson(v));
      });
    }
    if (json['recipeStep'] != null) {
      recipeStep = <RecipeStep>[];
      json['recipeStep'].forEach((v) {
        recipeStep!.add(RecipeStep.fromJson(v));
      });
    }
    utensil = json['utensil'].cast<String>();
    recipeReaction = json['recipeReaction'] != null
        ? RecipeReaction.fromJson(json['recipeReaction'])
        : null;
    createdBy = json['createdBy'] != null
        ? CreatedBy.fromJson(json['createdBy'])
        : null;
    reaction = json['reaction'].cast<String>();
    userView = json['UserView'];
    count = json['count'] != null ? Count.fromJson(json['count']) : null;
    if (json['recipes_brand'] != null) {
      recipesBrand = <RecipesBrand>[];
      json['recipes_brand'].forEach((v) {
        recipesBrand!.add(RecipesBrand.fromJson(v));
      });
    }
    if (json['recipes_ingredients'] != null) {
      recipesIngredients = <RecipesIngredients>[];
      json['recipes_ingredients'].forEach((v) {
        recipesIngredients!.add(RecipesIngredients.fromJson(v));
      });
    }
    recipesCookingTime = json['recipes_cooking_time'] != null
        ? RecipesCookingTime.fromJson(json['recipes_cooking_time'])
        : null;
    if (json['recipes_steps'] != null) {
      recipesSteps = <RecipesSteps>[];
      json['recipes_steps'].forEach((v) {
        recipesSteps!.add(RecipesSteps.fromJson(v));
      });
    }
    flag = json['flag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['name'] = name;
    data['slug'] = slug;
    data['cover_photo'] = coverPhoto;
    data['diet_category'] = dietCategory;
    data['portion_qty'] = portionQty;
    data['portion_type'] = portionType;
    data['cuisine_type'] = cuisineType;
    data['dish_type'] = dishType;
    data['notes'] = notes;
    data['recipe_type'] = recipeType;
    data['status'] = status;
    data['published_date'] = publishedDate;
    data['ip_address'] = ipAddress;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['language'] = language;
    data['description'] = description;
    if (brands != null) {
      data['brands'] = brands!.map((v) => v.toJson()).toList();
    }
    if (cookingTime != null) {
      data['cookingTime'] = cookingTime!.toJson();
    }
    if (ingredient != null) {
      data['ingredient'] = ingredient!.map((v) => v.toJson()).toList();
    }
    if (recipeStep != null) {
      data['recipeStep'] = recipeStep!.map((v) => v.toJson()).toList();
    }
    data['utensil'] = utensil;
    if (createdBy != null) {
      data['createdBy'] = createdBy!.toJson();
    }
    if (recipeReaction != null) {
      data['recipeReaction'] = recipeReaction!.toJson();
    }
    data['reaction'] = reaction;
    data['UserView'] = userView;
    if (count != null) {
      data['count'] = count!.toJson();
    }
    if (recipesBrand != null) {
      data['recipes_brand'] =
          recipesBrand!.map((v) => v.toJson()).toList();
    }
    if (recipesIngredients != null) {
      data['recipes_ingredients'] =
          recipesIngredients!.map((v) => v.toJson()).toList();
    }
    if (recipesCookingTime != null) {
      data['recipes_cooking_time'] = recipesCookingTime!.toJson();
    }
    if (recipesSteps != null) {
      data['recipes_steps'] =
          recipesSteps!.map((v) => v.toJson()).toList();
    }
    data['flag'] = flag;
    return data;
  }
}

class Brands {
  String? title;
  String? description;
  int? recipeId;

  Brands({this.title, this.description, this.recipeId});

  Brands.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    recipeId = json['recipe_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['description'] = description;
    data['recipe_id'] = recipeId;
    return data;
  }
}
class CookingTime {
  int? preparationTime;
  int? cookingTime;
  int? bakingTime;
  int? restingTime;
  int? recipeId;

  CookingTime(
      {this.preparationTime,
        this.cookingTime,
        this.bakingTime,
        this.restingTime,
        this.recipeId});

  CookingTime.fromJson(Map<String, dynamic> json) {
    preparationTime = json['preparation_time'];
    cookingTime = json['cooking_time'];
    bakingTime = json['baking_time'];
    restingTime = json['resting_time'];
    recipeId = json['recipe_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['preparation_time'] = preparationTime;
    data['cooking_time'] = cookingTime;
    data['baking_time'] = bakingTime;
    data['resting_time'] = restingTime;
    data['recipe_id'] = recipeId;
    return data;
  }
}

class Ingredient {
  var qty;
  int? unitId;
  String? ingredient;
  int? recipeId;

  Ingredient({this.qty, this.unitId, this.ingredient, this.recipeId});

  Ingredient.fromJson(Map<String, dynamic> json) {
    qty = json['qty'];
    unitId = json['unit_id'];
    ingredient = json['ingredient'];
    recipeId = json['recipe_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['qty'] = qty;
    data['unit_id'] = unitId;
    data['ingredient'] = ingredient;
    data['recipe_id'] = recipeId;
    return data;
  }
}

class RecipeStep {
  String? file;
  String? description;
  String? type;
  int? recipeId;

  RecipeStep({this.file, this.description, this.type, this.recipeId});

  RecipeStep.fromJson(Map<String, dynamic> json) {
    file = json['file'];
    description = json['description'];
    type = json['type'];
    recipeId = json['recipe_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['file'] = file;
    data['description'] = description;
    data['type'] = type;
    data['recipe_id'] = recipeId;
    return data;
  }
}

class CreatedBy {
  int? id;
  String? name;
  List<Images>? images;


  CreatedBy({this.id, this.name,this.images});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  String? imagePath;
  int? frontUsersId;

  Images({this.imagePath, this.frontUsersId});

  Images.fromJson(Map<String, dynamic> json) {
    imagePath = json['image_path'];
    frontUsersId = json['front_users_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image_path'] = imagePath;
    data['front_users_id'] = frontUsersId;
    return data;
  }
}


class Count {
  int? iMadeItCount;
  int? reactionCount;

  Count({this.iMadeItCount, this.reactionCount});

  Count.fromJson(Map<String, dynamic> json) {
    iMadeItCount = json['iMadeItCount'];
    reactionCount = json['reactionCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['iMadeItCount'] = iMadeItCount;
    data['reactionCount'] = reactionCount;
    return data;
  }
}

class RecipesBrand {
  String? title;
  String? description;

  RecipesBrand({this.title, this.description});

  RecipesBrand.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['description'] = description;
    return data;
  }
}


class RecipesIngredients {
  var qty;
  int? unitId;
  String? ingredient;

  RecipesIngredients({this.qty, this.unitId, this.ingredient});

  RecipesIngredients.fromJson(Map<String, dynamic> json) {
    qty = json['qty'];
    unitId = json['unit_id'];
    ingredient = json['ingredient'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['qty'] = qty;
    data['unit_id'] = unitId;
    data['ingredient'] = ingredient;
    return data;
  }
}

class RecipesCookingTime {
  int? preparationTime;
  int? cookingTime;
  int? bakingTime;
  int? restingTime;

  RecipesCookingTime(
      {this.preparationTime,
        this.cookingTime,
        this.bakingTime,
        this.restingTime});

  RecipesCookingTime.fromJson(Map<String, dynamic> json) {
    preparationTime = json['preparation_time'];
    cookingTime = json['cooking_time'];
    bakingTime = json['baking_time'];
    restingTime = json['resting_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['preparation_time'] = preparationTime;
    data['cooking_time'] = cookingTime;
    data['baking_time'] = bakingTime;
    data['resting_time'] = restingTime;
    return data;
  }
}

class RecipesSteps {
  String? file;
  String? description;
  String? type;

  RecipesSteps({this.file, this.description, this.type});

  RecipesSteps.fromJson(Map<String, dynamic> json) {
    file = json['file'];
    description = json['description'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['file'] = file;
    data['description'] = description;
    data['type'] = type;
    return data;
  }
}
class RecipeReaction {
  String? reaction;
  int? recipeId;

  RecipeReaction({this.reaction, this.recipeId});

  RecipeReaction.fromJson(Map<String, dynamic> json) {
    reaction = json['reaction'];
    recipeId = json['recipe_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reaction'] = reaction;
    data['recipe_id'] = recipeId;
    return data;
  }
}