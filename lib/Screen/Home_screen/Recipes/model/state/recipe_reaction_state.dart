/// File Name :recipe_reaction_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 14-September-2022
/// Purpose : Recipe Reaction State
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_reaction_response.dart';

import '../../../../../base/base_ui_state.dart';


class RecipeReactionState extends BaseUiState<RecipeReactionResponse> {
  RecipeReactionResponse? recipeReactionResponse;

  RecipeReactionState();

  /// Loading state
  RecipeReactionState.loading() : super.loading();

  /// Completed state
  RecipeReactionState.completed(RecipeReactionResponse recipeReactionResponse) : super.completed(data: recipeReactionResponse);

  /// Error state
  RecipeReactionState.error(
      dynamic exception, {
        this.recipeReactionResponse,
      }) : super.error(exception);
}
