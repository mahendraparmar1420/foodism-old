/// File Name :recipe_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 05-September-2022
/// Purpose : Login With Phone
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/recipe_addbookmark_ds.dart';
import '../state/recipe_bookmark_add_state.dart';

class RecipeAddBookMarkBloc extends BaseBloc {
  final _bookMarkAddDS = RecipeBookMarkAddDS();

  final bookMarkState = PublishSubject<RecipeBookMarkAddState>();

  void recipeAddBookMarkDs({required String url}) {
    final result = _bookMarkAddDS
        .recipeBookMarkAddDS(url: url)
        .map((data) => RecipeBookMarkAddState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RecipeBookMarkAddState.error(error);
    }).startWith(RecipeBookMarkAddState.loading());
    result.listen((event) {
      if (event.isError()) {
        bookMarkState.add(RecipeBookMarkAddState.error(
          event.error,
          recipeAddBookMarkResponse: event.data,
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
