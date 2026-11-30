class RecipeListRequest {
  String? myRecipe;
  String? page;
  String? limit;
  List<int>? diet_category;
  String? cookingTime;
  List<int>? cuisinesType;
  List<int>? dishType;
  List<String>? recipeTab;
  String? order;
  String? orderDirection;
  String? userId;
  String? search;
  int? status;
  String? recipeIngredientCount;

  RecipeListRequest(
      {this.myRecipe,
      this.page,
      this.limit,
      this.diet_category,
      this.cookingTime,
      this.cuisinesType,
      this.dishType,
      this.recipeTab,
      this.order,
      this.orderDirection,
      this.userId,
      this.search,
        this.status,
        this.recipeIngredientCount,
      });

  RecipeListRequest.fromJson(Map<String, dynamic> json) {
    myRecipe = json['myRecipe'];
    page = json["page"];
    limit = json["limit"];
    diet_category = json["diet_category[]"];
    cookingTime = json["cookingTime"];
    cuisinesType = json["cuisine_type[]"];
    dishType = json["dish_type[]"];
    recipeTab = json["recipe_type[]"];
    order = json["order"];
    orderDirection = json["order_diraction"];
    userId = json['user_id'];
    search = json["q"];
    status = json['status'];
    recipeIngredientCount = json['recipeIngredientCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['myRecipe'] = myRecipe;
    data["page"] = page;
    data["limit"] = limit;
    data["diet_category[]"] = diet_category;
    data["cookingTime"] = cookingTime;
    data["cuisine_type[]"] = cuisinesType;
    data["dish_type[]"] = dishType;
    data["recipe_type[]"] = recipeTab;
    data["order"] = order;
    data['order_diraction'] = orderDirection;
    data['user_id'] = userId;
    data["q"] = search;
    data['status'] = status;
    data['recipeIngredientCount'] = recipeIngredientCount;
    return data;
  }
}
