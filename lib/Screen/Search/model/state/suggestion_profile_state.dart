/// File Name :suggestion_profile_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 24-Jan-2023
/// Purpose : profile Suggestion Search

import '../../../../../base/base_ui_state.dart';
import '../entity/suggestion_recipe_model.dart';


class ProfileSuggestionState extends BaseUiState<SuggestionListModel> {
  SuggestionListModel? suggestionRecipeListModel;

  ProfileSuggestionState();

  /// Loading state
  ProfileSuggestionState.loading() : super.loading();

  /// Completed state
  ProfileSuggestionState.completed(SuggestionListModel suggestionRecipeListModel) : super.completed(data: suggestionRecipeListModel);

  /// Error state
  ProfileSuggestionState.error(
      dynamic exception, {
        this.suggestionRecipeListModel,
      }) : super.error(exception);
}
