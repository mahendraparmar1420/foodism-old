/// File Name :recipe_bookmark_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe Add Bookmark State
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_addbookmark_response.dart';

import '../../../../../base/base_ui_state.dart';
import '../entity/recipe_bookmark.dart';

class RecipeBookMarkAddState extends BaseUiState<RecipeAddBookMarkResponse> {
  RecipeAddBookMarkResponse? recipeAddBookMarkResponse;

  RecipeBookMarkAddState();

  /// Loading state
  RecipeBookMarkAddState.loading() : super.loading();

  /// Completed state
  RecipeBookMarkAddState.completed(RecipeAddBookMarkResponse recipeAddBookMarkResponse)
      : super.completed(data: recipeAddBookMarkResponse);

  /// Error state
  RecipeBookMarkAddState.error(
      dynamic exception, {
        this.recipeAddBookMarkResponse,
      }) : super.error(exception);
}
