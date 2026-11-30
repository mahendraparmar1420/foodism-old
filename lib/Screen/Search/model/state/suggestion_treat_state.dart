/// File Name :suggestion_treat_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 24-Jan-2023
/// Purpose : treat Suggestion Search

import '../../../../../base/base_ui_state.dart';
import '../entity/suggestion_treat_model.dart';


class TreatSuggestionState extends BaseUiState<SuggestionTreatListModel> {
  SuggestionTreatListModel? suggestionRecipeListModel;

  TreatSuggestionState();

  /// Loading state
  TreatSuggestionState.loading() : super.loading();

  /// Completed state
  TreatSuggestionState.completed(SuggestionTreatListModel suggestionRecipeListModel) : super.completed(data: suggestionRecipeListModel);

  /// Error state
  TreatSuggestionState.error(
      dynamic exception, {
        this.suggestionRecipeListModel,
      }) : super.error(exception);
}
