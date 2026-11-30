/// File Name :recipe_bookmark_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe Add Bookmark State
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_addbookmark_response.dart';

import '../../../../../base/base_ui_state.dart';
import '../entity/recipe_bookmark.dart';

class RecipeBookMarkState extends BaseUiState<RecipeBookMarkResponse> {
  RecipeBookMarkResponse? recipeBookMarkResponse;

  RecipeBookMarkState();

  /// Loading state
  RecipeBookMarkState.loading() : super.loading();

  /// Completed state
  RecipeBookMarkState.completed(RecipeBookMarkResponse recipeBookMarkResponse)
      : super.completed(data: recipeBookMarkResponse);

  /// Error state
  RecipeBookMarkState.error(
      dynamic exception, {
        this.recipeBookMarkResponse,
      }) : super.error(exception);
}
