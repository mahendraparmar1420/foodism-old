/// File Name : bank_add_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 28-OCT-2022
/// Purpose : for storing user bank
import '../../../../base/base_ui_state.dart';
import '../entity/bank_add_response.dart';

class UserBankAddState extends BaseUiState<UserBankAddResponse> {
  UserBankAddResponse? userBankAddResponse;

  UserBankAddState();

  /// Loading state
  UserBankAddState.loading() : super.loading();

  /// Completed state
  UserBankAddState.completed(UserBankAddResponse userBankAddResponse)
      : super.completed(data: userBankAddResponse);

  /// Error state
  UserBankAddState.error(
    dynamic exception, {
    this.userBankAddResponse,
  }) : super.error(exception);
}
