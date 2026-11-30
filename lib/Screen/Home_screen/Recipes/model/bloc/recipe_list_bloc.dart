/// File Name :recipe_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Home_screen/Recipes/model/ds/recipe_list_ds.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_list_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../entity/recipe_list_request.dart';

  class RecipeListBloc extends BaseBloc {
  final _recipeListDS = RecipeListDS();

  final recipeState = PublishSubject<RecipeListState>();

  void recipeListDS({required RecipeListRequest recipeListRequest}) {
    final result = _recipeListDS
        .recipeListDS(recipeListRequest: recipeListRequest)
        .map((data) => RecipeListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RecipeListState.error(error);
    }).startWith(RecipeListState.loading());
    result.listen((event) {
      if (event.isError()) {
        recipeState.add(RecipeListState.error(
          event.error,
          recipeListResponse: event.data,
        ));
      } else {
        recipeState.add(event);
      }
    });
  }

  @override
  void dispose() {
    recipeState.close();
    super.dispose();
  }
}
