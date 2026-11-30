/// File Name : bank_list_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 27-OCT-2022
/// Purpose : for getting all user bank List
import '../../../../base/base_ui_state.dart';
import '../entity/bank_list_response.dart';

class UserBankListState extends BaseUiState<UserBankListResponse> {
  UserBankListResponse? userBankListResponse;

  UserBankListState();

  /// Loading state
  UserBankListState.loading() : super.loading();

  /// Completed state
  UserBankListState.completed(UserBankListResponse userBankListResponse)
      : super.completed(data: userBankListResponse);

  /// Error state
  UserBankListState.error(
    dynamic exception, {
    this.userBankListResponse,
  }) : super.error(exception);
}
