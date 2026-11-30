/// File Name :profile_filter_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-Dec-2022
/// Purpose : Recipe Suggestion Bloc
import 'package:foodism/Screen/Home_screen/Recipes/model/ds/recipe_list_ds.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_list_state.dart';
import 'package:foodism/Screen/Search/model/entity/profile_filter_request.dart';
import 'package:foodism/Screen/Search/model/entity/recipe_suggestion_request.dart';
import 'package:foodism/Screen/Search/model/state/profile_filter_state.dart';
import 'package:foodism/Screen/Search/model/state/suggestion_recipe_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/profile_filter_ds.dart';
import '../ds/suggestion_recipe_ds.dart';

class RecipeSuggestionBloc extends BaseBloc {
  final _recipeFilterDs = RecipeSuggestionDS();

  final recipeState = PublishSubject<RecipeSuggestionState>();

  void recipeSuggestionDs({required SuggestionRequest recipeSuggestionRequest}) {
    final result = _recipeFilterDs
        .recipeSuggestionDS(recipeSuggestionRequest: recipeSuggestionRequest)
        .map((data) => RecipeSuggestionState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RecipeSuggestionState.error(error);
    }).startWith(RecipeSuggestionState.loading());
    result.listen((event) {
      if (event.isError()) {
        recipeState.add(RecipeSuggestionState.error(
          event.error,
          suggestionRecipeListModel:  event.data,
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
