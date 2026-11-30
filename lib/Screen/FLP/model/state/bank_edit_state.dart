import '../../../../base/base_ui_state.dart';
import '../entity/edit_bank_response.dart';

class UserBankEditState extends BaseUiState<EditBankResponse> {
  EditBankResponse? editBankResponse;

  UserBankEditState();

  /// Loading state
  UserBankEditState.loading() : super.loading();

  /// Completed state
  UserBankEditState.completed(EditBankResponse editBankResponse)
      : super.completed(data: editBankResponse);

  /// Error state
  UserBankEditState.error(
    dynamic exception, {
    this.editBankResponse,
  }) : super.error(exception);
}
