import 'package:foodism/Screen/Home_screen/Events/model/ds/bookmark_remove_event_ds.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/bookmark_add_event_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/bookmark_remove_event_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

/// File Name :bookmark_remove_event_Bloc.dart
/// Created by: Aatman Shah
/// Created Date : 16-September-2022
/// Purpose : Bookmark remove event bloc

class BookmarkRemoveEventBloc extends BaseBloc {
  final _bookmarkRemoveEventDs = BookmarkRemoveDS();

  final bookmarkRemoveEventState = PublishSubject<BookmarkRemoveEventState>();

  void bookmarkRemoveEventDs({required BookmarkRemoveEventRequest bookmarkRemoveEventRequest}) {
    final result = _bookmarkRemoveEventDs.bookmarkEventRemoveState(bookmarkRemoveEventRequest: bookmarkRemoveEventRequest)
        .map((data) => BookmarkRemoveEventState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return BookmarkRemoveEventState.error(error);
    }).startWith(BookmarkRemoveEventState.loading());

    result.listen((event) {
      if (event.isError()) {
        bookmarkRemoveEventState.add(BookmarkRemoveEventState.error(event.error, bookmarkRemoveEventResponse: event.bookmarkRemoveEventResponse));
      } else {
        bookmarkRemoveEventState.add(event);
      }
    });
  }

  @override
  void dispose() {
    bookmarkRemoveEventState.close();
    super.dispose();
  }
}