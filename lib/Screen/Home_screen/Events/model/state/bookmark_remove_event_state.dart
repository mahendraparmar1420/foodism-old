import 'package:foodism/Screen/Home_screen/Events/model/entity/bookmark_remove_event_response.dart';

import '../../../../../base/base_ui_state.dart';

/// File Name :bookmark_remove_event_state.dart
/// Created by: Aatman Shah
/// Created Date : 16-September-2022
/// Purpose : bookmark remove event state

class BookmarkRemoveEventState extends BaseUiState<BookmarkRemoveEventResponse> {
  BookmarkRemoveEventResponse? bookmarkRemoveEventResponse;

  BookmarkRemoveEventState();
  /// Loading state
  BookmarkRemoveEventState.loading() : super.loading();

  /// Completed state
  BookmarkRemoveEventState.completed(BookmarkRemoveEventResponse bookmarkRemoveEventResponse) : super.completed(data: bookmarkRemoveEventResponse);

  /// Error state
  BookmarkRemoveEventState.error(
      dynamic exception, {
        this.bookmarkRemoveEventResponse,
      }) : super.error(exception);
}