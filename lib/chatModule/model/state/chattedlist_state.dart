/// File Name : chatted_list_state.dart
/// Created by: Hardik Dangar
/// Created Date : 18-October-2022
/// Purpose : chatted list user


import '../../../../../base/base_ui_state.dart';
import '../entity/chattedlist_response.dart';


class ChattedUserListState extends BaseUiState<ChattedListResponse> {
  ChattedListResponse? chattedListResponse;

  ChattedUserListState();

  /// Loading state
  ChattedUserListState.loading() : super.loading();

  /// Completed state
  ChattedUserListState.completed(ChattedListResponse chattedListResponse) : super.completed(data: chattedListResponse);

  /// Error state
  ChattedUserListState.error(
      dynamic exception, {
        this.chattedListResponse,
      }) : super.error(exception);
}
