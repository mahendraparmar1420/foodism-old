/// File Name :recipe_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 05-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_count_add_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_count_add_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/recipe_count_add_ds.dart';

class RecipeAddCountBloc extends BaseBloc {
  final _recipeCountAddDs = RecipeCountAddDs();

  final bookMarkState = PublishSubject<RecipeCountAddState>();

  void recipeAddBookMarkDs({required RecipeAddCountRequest recipeAddCountRequest}) {
    final result = _recipeCountAddDs
        .recipeCountAddDs(recipeAddCountRequest: recipeAddCountRequest)
        .map((data) => RecipeCountAddState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RecipeCountAddState.error(error);
    }).startWith(RecipeCountAddState.loading());
    result.listen((event) {
      if (event.isError()) {
        bookMarkState.add(RecipeCountAddState.error(
          event.error,
          recipeAddCountResponse:  event.data,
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
