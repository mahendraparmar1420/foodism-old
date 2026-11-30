/// File Name :recipe_detailed_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Home_screen/Recipes/model/ds/recipe_detailed_ds.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../state/recipe_detailed_state.dart';

class RecipeDetailedBloc extends BaseBloc {
  final _recipeDetailedDS = RecipeDetailedDS();

  final detailedState = PublishSubject<RecipeDetailedState>();

  void recipeDetailedDs({required String url}) {
    final result = _recipeDetailedDS
        .recipeDetailedDS(url: url)
        .map((data) => RecipeDetailedState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RecipeDetailedState.error(error);
    }).startWith(RecipeDetailedState.loading());
    result.listen((event) {
      if (event.isError()) {
        detailedState.add(RecipeDetailedState.error(
          event.error,
          recipeDetailedResponse: event.data,
        ));
      } else {
        detailedState.add(event);
      }
    });
  }

  @override
  void dispose() {
    detailedState.close();

    super.dispose();
  }
}
