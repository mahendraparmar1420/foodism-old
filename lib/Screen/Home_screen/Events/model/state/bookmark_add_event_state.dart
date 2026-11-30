import 'package:foodism/Screen/Home_screen/Events/model/entity/bookmark_add_event_response.dart';

import '../../../../../base/base_ui_state.dart';

/// File Name :bookmark_add_event_state.dart
/// Created by: Aatman Shah
/// Created Date : 16-September-2022
/// Purpose : bookmark add event state

class BookmarkAddEventState extends BaseUiState<BookmarkAddEventResponse> {
  BookmarkAddEventResponse? bookmarkAddEventResponse;

  BookmarkAddEventState();

  /// Loading state
  BookmarkAddEventState.loading() : super.loading();

  /// Completed state
  BookmarkAddEventState.completed(BookmarkAddEventResponse bookmarkAddEventResponse)
      : super.completed(data: bookmarkAddEventResponse);

  /// Error state
  BookmarkAddEventState.error(
      dynamic exception, {
        this.bookmarkAddEventResponse,
      }) : super.error(exception);
}
