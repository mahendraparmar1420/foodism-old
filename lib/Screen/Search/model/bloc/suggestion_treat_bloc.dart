/// File Name :suggestion_treat_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 24-Jan-2023
/// Purpose : Treat Suggestion Bloc

import 'package:foodism/Screen/Search/model/entity/recipe_suggestion_request.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/suggestion_treat_ds.dart';
import '../state/suggestion_treat_state.dart';

class TreatSuggestionBloc extends BaseBloc {
  final _treatFilterDs = TreatSuggestionDS();

  final treatState = PublishSubject<TreatSuggestionState>();

  void treatSuggestionDs({required SuggestionRequest recipeSuggestionRequest}) {
    final result = _treatFilterDs
        .treatSuggestionDS(recipeSuggestionRequest: recipeSuggestionRequest)
        .map((data) => TreatSuggestionState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return TreatSuggestionState.error(error);
    }).startWith(TreatSuggestionState.loading());
    result.listen((event) {
      if (event.isError()) {
        treatState.add(TreatSuggestionState.error(
          event.error,
          suggestionRecipeListModel:  event.data,
        ));
      } else {
        treatState.add(event);
      }
    });
  }

  @override
  void dispose() {
    treatState.close();
    super.dispose();
  }
}
