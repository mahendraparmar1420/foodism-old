/// File Name :recipe_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Home_screen/Recipes/model/ds/recipe_list_ds.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_bookmark_state.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_list_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/recipe_bookmark_ds.dart';
import '../entity/recipe_list_request.dart';

class RecipeBookMarkBloc extends BaseBloc {
  final _recipebookmarkDS = RecipeBookMarkDs();

  final bookmarkState = PublishSubject<RecipeBookMarkState>();

  void recipeBookMarkDS() {
    final result = _recipebookmarkDS
        .recipeBookMarkDs()
        .map((data) => RecipeBookMarkState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RecipeBookMarkState.error(error);
    }).startWith(RecipeBookMarkState.loading());
    result.listen((event) {
      if (event.isError()) {
        bookmarkState.add(RecipeBookMarkState.error(
          event.error,
          recipeBookMarkResponse:   event.data,
        ));
      } else {
        bookmarkState.add(event);
      }
    });
  }

  @override
  void dispose() {
    bookmarkState.close();

    super.dispose();
  }
}
