/// File Name :recipe_reaction_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 14-September-2022
/// Purpose : Recipe Reaction State
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_reaction_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_reaction_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/recipe_reaction_ds.dart';

class RecipeReactionBloc extends BaseBloc {
  final _recipeReactionDs = RecipeReactionDs();

  final bookMarkState = PublishSubject<RecipeReactionState>();

  void recipeReactionDs(
      {required RecipeReactionRequest recipeReactionRequest}) {
    final result = _recipeReactionDs
        .recipeReactionDS(reactionRequest: recipeReactionRequest)
        .map((data) => RecipeReactionState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RecipeReactionState.error(error);
    }).startWith(RecipeReactionState.loading());
    result.listen((event) {
      if (event.isError()) {
        bookMarkState.add(RecipeReactionState.error(
          event.error,
          recipeReactionResponse: event.data,
        ));
      } else {
        bookMarkState.add(event);
      }
    });
  }

  @override
  void dispose() {
    bookMarkState.close();

    super.dispose();
  }
}
