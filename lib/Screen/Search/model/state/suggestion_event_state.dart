/// File Name :suggestion_event_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 24-Jan-2023
/// Purpose : event Suggestion Search

import '../../../../../base/base_ui_state.dart';
import '../entity/suggestion_recipe_model.dart';


class EventSuggestionState extends BaseUiState<SuggestionListModel> {
  SuggestionListModel? suggestionRecipeListModel;

  EventSuggestionState();

  /// Loading state
  EventSuggestionState.loading() : super.loading();

  /// Completed state
  EventSuggestionState.completed(SuggestionListModel suggestionRecipeListModel) : super.completed(data: suggestionRecipeListModel);

  /// Error state
  EventSuggestionState.error(
      dynamic exception, {
        this.suggestionRecipeListModel,
      }) : super.error(exception);
}
