/// File Name : add_recipe_state.dart
/// Created by: Hardik Dangar
/// Created Date : 15-SEPT-2022
/// Purpose : Add Recipe state

import '../../../../base/base_ui_state.dart';
import '../entity/add_recipe_responce.dart';


class AddRecipeState extends BaseUiState<AddRecipeResponse> {
  AddRecipeResponse? addRecipeResponse;

  AddRecipeState();

  /// Loading state
  AddRecipeState.loading() : super.loading();

  /// Completed state
  AddRecipeState.completed(AddRecipeResponse addRecipeResponse)
      : super.completed(data: addRecipeResponse);

  /// Error state
  AddRecipeState.error(
      dynamic exception, {
        this.addRecipeResponse,
      }) : super.error(exception);
}