class RecipeAddCountRequest {
  String? recipeId;
  String? userId;
  String? userIp;
  RecipeAddCountRequest({this.recipeId,this.userId,this.userIp});
  RecipeAddCountRequest.fromJson(Map<String, dynamic> json) {
    recipeId = json['recipe_id'];
    userId = json['user_id'];
    userIp = json['ip_address'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['recipe_id'] = recipeId;
    data['user_id'] = userId;
    data['ip_address'] = userIp;
    return data;
  }
}
