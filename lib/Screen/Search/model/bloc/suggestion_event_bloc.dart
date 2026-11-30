/// File Name :suggestion_event_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 24-Jan-2023
/// Purpose : Event Suggestion Bloc

import 'package:foodism/Screen/Search/model/entity/recipe_suggestion_request.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/suggestion_event_ds.dart';
import '../state/suggestion_event_state.dart';

class EventSuggestionBloc extends BaseBloc {
  final _eventFilterDs = EventSuggestionDS();

  final eventState = PublishSubject<EventSuggestionState>();

  void eventSuggestionDs({required SuggestionRequest suggestionRequest}) {
    final result = _eventFilterDs
        .eventSuggestionDS(recipeSuggestionRequest: suggestionRequest)
        .map((data) => EventSuggestionState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return EventSuggestionState.error(error);
    }).startWith(EventSuggestionState.loading());
    result.listen((event) {
      if (event.isError()) {
        eventState.add(EventSuggestionState.error(
          event.error,
          suggestionRecipeListModel:  event.data,
        ));
      } else {
        eventState.add(event);
      }
    });
  }

  @override
  void dispose() {
    eventState.close();
    super.dispose();
  }
}
