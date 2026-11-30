/// File Name :recipe_count_add_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 22-September-2022
/// Purpose : Recipe Count Add State
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_addbookmark_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_count_add_response.dart';

import '../../../../../base/base_ui_state.dart';
import '../entity/recipe_bookmark.dart';

class RecipeCountAddState extends BaseUiState<RecipeAddCountResponse> {
  RecipeAddCountResponse? recipeAddCountResponse;

  RecipeCountAddState();

  /// Loading state
  RecipeCountAddState.loading() : super.loading();

  /// Completed state
  RecipeCountAddState.completed(RecipeAddCountResponse recipeAddCountResponse)
      : super.completed(data: recipeAddCountResponse);

  /// Error state
  RecipeCountAddState.error(
      dynamic exception, {
        this.recipeAddCountResponse,
      }) : super.error(exception);
}
