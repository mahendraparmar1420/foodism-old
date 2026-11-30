/// File Name :recipe_delete_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 21-September-2022
/// Purpose : Recipe Delete State
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/delete_recipe_response.dart';

import '../../../../../base/base_ui_state.dart';


class DeleteRecipeState extends BaseUiState<DeleteRecipeResponse> {
  DeleteRecipeResponse? deleteRecipeResponse;

  DeleteRecipeState();

  /// Loading state
  DeleteRecipeState.loading() : super.loading();

  /// Completed state
  DeleteRecipeState.completed(DeleteRecipeResponse madeItResponse)
      : super.completed(data: madeItResponse);

  /// Error state
  DeleteRecipeState.error(
      dynamic exception, {
        this.deleteRecipeResponse,
      }) : super.error(exception);
}
