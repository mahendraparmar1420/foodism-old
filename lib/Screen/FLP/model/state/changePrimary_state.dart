/// File Name : changePrimary_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-OCT-2022
/// Purpose : for Change Primary State Bloc


import '../../../../base/base_ui_state.dart';
import '../entity/changePrimary_response.dart';

class ChangePrimaryState extends BaseUiState<ChangePrimaryResponse> {
  ChangePrimaryResponse? changePrimaryResponse;

  ChangePrimaryState();

  /// Loading state
  ChangePrimaryState.loading() : super.loading();

  /// Completed state
  ChangePrimaryState.completed(ChangePrimaryResponse changePrimaryResponse) : super.completed(data: changePrimaryResponse);

  /// Error state
  ChangePrimaryState.error(
      dynamic exception, {
        this.changePrimaryResponse,
      }) : super.error(exception);
}
