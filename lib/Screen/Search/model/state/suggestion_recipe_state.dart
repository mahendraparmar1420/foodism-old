/// File Name :suggestion_recipe_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-Dec-2022
/// Purpose : Recipe Suggestion List

import '../../../../../base/base_ui_state.dart';
import '../entity/suggestion_recipe_model.dart';


class RecipeSuggestionState extends BaseUiState<SuggestionListModel> {
  SuggestionListModel? suggestionRecipeListModel;

  RecipeSuggestionState();

  /// Loading state
  RecipeSuggestionState.loading() : super.loading();

  /// Completed state
  RecipeSuggestionState.completed(SuggestionListModel suggestionRecipeListModel) : super.completed(data: suggestionRecipeListModel);

  /// Error state
  RecipeSuggestionState.error(
      dynamic exception, {
        this.suggestionRecipeListModel,
      }) : super.error(exception);
}
