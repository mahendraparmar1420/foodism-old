/// File Name :recipe_list_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe List State
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';

import '../../../../../base/base_ui_state.dart';


class RecipeListState extends BaseUiState<RecipeListResponse> {
  RecipeListResponse? recipeListResponse;

  RecipeListState();

  /// Loading state
  RecipeListState.loading() : super.loading();

  /// Completed state
  RecipeListState.completed(RecipeListResponse recipeListResponse) : super.completed(data: recipeListResponse);

  /// Error state
  RecipeListState.error(
      dynamic exception, {
        this.recipeListResponse,
      }) : super.error(exception);
}
