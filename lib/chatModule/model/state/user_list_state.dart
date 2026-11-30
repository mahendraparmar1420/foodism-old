/// File Name : user_list_state.dart
/// Created by: Hardik Dangar
/// Created Date : 27-October-2022
/// Purpose : user list

import '../../../../../base/base_ui_state.dart';
import '../entity/user_list_response.dart';


class UserListState extends BaseUiState<userListResponse> {
  userListResponse? listResponse;

  UserListState();

  /// Loading state
  UserListState.loading() : super.loading();

  /// Completed state
  UserListState.completed(userListResponse listResponse) : super.completed(data: listResponse);

  /// Error state
  UserListState.error(
      dynamic exception, {
        this.listResponse,
      }) : super.error(exception);
}
