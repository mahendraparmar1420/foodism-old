/// File Name :event_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 12-September-2022
/// Purpose : Event View bloc
import 'package:foodism/Screen/Home_screen/Events/model/ds/event_view_ds.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/event_view_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class EventViewBloc extends BaseBloc {
  final _eventViewDS = EventViewDs();

  final eventState = PublishSubject<EventViewState>();

  void eventListDs({required String url}) {
    final result = _eventViewDS
        .eventViewDS(url: url)
        .map((data) => EventViewState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return EventViewState.error(error);
    }).startWith(EventViewState.loading());
    result.listen((event) {
      if (event.isError()) {
        eventState.add(EventViewState.error(
          event.error,
          eventViewResponse: event.data,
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
