/// File Name :recipe_detailed_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 06-SEPT-2022
/// Purpose : Recipe Detailed State

import '../../../../../base/base_ui_state.dart';
import '../entity/recipe_detailed_response.dart';

class RecipeDetailedState extends BaseUiState<RecipeDetailedResponse> {
  RecipeDetailedResponse? recipeDetailedResponse;

  RecipeDetailedState();

  /// Loading state
  RecipeDetailedState.loading() : super.loading();

  /// Completed state
  RecipeDetailedState.completed(RecipeDetailedResponse recipeDetailedResponse)
      : super.completed(data: recipeDetailedResponse);

  /// Error state
  RecipeDetailedState.error(
      dynamic exception, {
        this.recipeDetailedResponse,
      }) : super.error(exception);
}
