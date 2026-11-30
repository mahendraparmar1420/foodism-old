import 'package:foodism/Screen/Home_screen/Events/model/ds/bookmark_add_event_ds.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/bookmark_add_event_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../entity/bookmark_add_event_request.dart';

/// File Name :bookmark_add_event_Bloc.dart
/// Created by: Aatman Shah
/// Created Date : 16-September-2022
/// Purpose : Bookmark add event bloc

class BookmarkAddEventBloc extends BaseBloc {
  final _bookmarkAddEventDs = BookmarkAddEventDs();

  final bookmarkAddEventState = PublishSubject<BookmarkAddEventState>();

  void bookmarkAddEventDs({required BookmarkAddEventRequest bookmarkAddEventRequest}) {
    final result = _bookmarkAddEventDs
        .bookmarkAddEventDS(bookmarkAddEventRequest: bookmarkAddEventRequest)
        .map((data) => BookmarkAddEventState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return BookmarkAddEventState.error(error);
    }).startWith(BookmarkAddEventState.loading());
    result.listen((event) {
      if (event.isError()) {
        bookmarkAddEventState.add(BookmarkAddEventState.error(
          event.error,
          bookmarkAddEventResponse: event.data,
        ));
      } else {
        bookmarkAddEventState.add(event);
      }
    });
  }

  @override
  void dispose() {
    bookmarkAddEventState.close();

    super.dispose();
  }
}