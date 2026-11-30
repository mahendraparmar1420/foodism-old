/// File Name :event_list_Bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 10-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Home_screen/Events/model/ds/event_list_ds.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_list_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/event_list_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class EventListBloc extends BaseBloc {
  final _eventListDS = EventListDs();

  final eventState = PublishSubject<EventListState>();

  void eventListDs({required EventListRequest eventListRequest}) {
    final result = _eventListDS
        .eventListDs(eventListRequest: eventListRequest)
        .map((data) => EventListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return EventListState.error(error);
    }).startWith(EventListState.loading());
    result.listen((event) {
      if (event.isError()) {
        eventState.add(EventListState.error(
          event.error,
          eventListResponse: event.data,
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
