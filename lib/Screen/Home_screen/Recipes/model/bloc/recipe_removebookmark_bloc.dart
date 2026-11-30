/// File Name :recipe_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 05-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Home_screen/Recipes/model/ds/recipe_removebookmark_ds.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_boomark_remove_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class RecipeRemoveBookMarkBloc extends BaseBloc {
  final _bookMarkRemoveDS = RecipeBookMarkRemoveDS();

  final bookMarkState = PublishSubject<RecipeBookMarkRemoveState>();

  void recipeRemoveBookMarkDs({required String url}) {
    final result = _bookMarkRemoveDS
        .recipeBookMarkRemoveDS(url: url)
        .map((data) => RecipeBookMarkRemoveState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RecipeBookMarkRemoveState.error(error);
    }).startWith(RecipeBookMarkRemoveState.loading());
    result.listen((event) {
      if (event.isError()) {
        bookMarkState.add(RecipeBookMarkRemoveState.error(
          event.error,
          recipeRemoveBookMarkResponse: event.data,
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
