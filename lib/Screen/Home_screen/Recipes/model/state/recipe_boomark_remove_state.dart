/// File Name :recipe_bookmark_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe Add Bookmark State
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_addbookmark_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_removebookmark_responce.dart';

import '../../../../../base/base_ui_state.dart';
import '../entity/recipe_bookmark.dart';

class RecipeBookMarkRemoveState extends BaseUiState<RecipeRemoveBookMarkResponse> {
  RecipeRemoveBookMarkResponse? recipeRemoveBookMarkResponse;

  RecipeBookMarkRemoveState();

  /// Loading state
  RecipeBookMarkRemoveState.loading() : super.loading();

  /// Completed state
  RecipeBookMarkRemoveState.completed(RecipeRemoveBookMarkResponse recipeRemoveBookMarkResponse)
      : super.completed(data: recipeRemoveBookMarkResponse);

  /// Error state
  RecipeBookMarkRemoveState.error(
      dynamic exception, {
        this.recipeRemoveBookMarkResponse,
      }) : super.error(exception);
}
