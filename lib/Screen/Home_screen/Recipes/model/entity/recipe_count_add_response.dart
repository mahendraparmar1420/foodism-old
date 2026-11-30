class RecipeAddCountResponse {
  bool? success;
  int? count;
  String? recipeId;

  RecipeAddCountResponse({this.success, this.count, this.recipeId});

  RecipeAddCountResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    count = json['count'];
    recipeId = json['recipe_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['count'] = this.count;
    data['recipe_id'] = this.recipeId;
    return data;
  }
}
