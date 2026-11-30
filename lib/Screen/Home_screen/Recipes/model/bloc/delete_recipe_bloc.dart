/// File Name :delete_recipe_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 21-September-2022
/// Purpose : Delete Recipe bloc
import 'package:foodism/Screen/Home_screen/Recipes/model/ds/delete_recipe_ds.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/delete_recipe_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class DeleteRecipeBloc extends BaseBloc {
  final _recipeDeleteDs = RecipeDeleteDS();

  final deleteRecipe = PublishSubject<DeleteRecipeState>();

  void recipeRemoveBookMarkDs({required String url}) {
    final result = _recipeDeleteDs
        .recipeDeleteDS(url: url)
        .map((data) => DeleteRecipeState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return DeleteRecipeState.error(error);
    }).startWith(DeleteRecipeState.loading());
    result.listen((event) {
      if (event.isError()) {
        deleteRecipe.add(DeleteRecipeState.error(
          event.error,
          deleteRecipeResponse:  event.data,
        ));
      } else {
        deleteRecipe.add(event);
      }
    });
  }

  @override
  void dispose() {
    deleteRecipe.close();
    super.dispose();
  }
}
