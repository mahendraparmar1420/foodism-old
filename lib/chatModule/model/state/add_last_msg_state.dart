/// File Name : add_last_msg_state.dart
/// Created by: Hardik Dangar
/// Created Date : 17-oct-2022
/// Purpose : Add Last Msg in chat

import '../../../../base/base_ui_state.dart';
import '../entity/add_last_msg_response.dart';


class AddLastMsgState extends BaseUiState<AddLastMsgResponse> {
  AddLastMsgResponse? addLastMsgResponse;

  AddLastMsgState();

  /// Loading state
  AddLastMsgState.loading() : super.loading();

  /// Completed state
  AddLastMsgState.completed(AddLastMsgResponse addLastMsgResponse)
      : super.completed(data: addLastMsgResponse);

  /// Error state
  AddLastMsgState.error(
      dynamic exception, {
        this.addLastMsgResponse,
      }) : super.error(exception);
}