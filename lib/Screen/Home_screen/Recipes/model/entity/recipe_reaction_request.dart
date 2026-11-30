class RecipeReactionRequest {
  String? recipeId;
  String? reaction;

  RecipeReactionRequest({this.recipeId, this.reaction});

  RecipeReactionRequest.fromJson(Map<String, dynamic> json) {
    recipeId = json['recipe_id'];
    reaction = json['reaction'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['recipe_id'] = this.recipeId;
    data['reaction'] = this.reaction;
    return data;
  }
}
