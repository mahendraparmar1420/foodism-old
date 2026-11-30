/// File Name : getUserBalance_State.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-OCT-2022
/// Purpose : for getting User Balance Bloc
import '../../../../base/base_ui_state.dart';
import '../entity/getUserBalanceResponse.dart';

class GetUserBalanceState extends BaseUiState<UserBalanceResponse> {
  UserBalanceResponse? getUserBalanceResponse;

  GetUserBalanceState();

  /// Loading state
  GetUserBalanceState.loading() : super.loading();

  /// Completed state
  GetUserBalanceState.completed(UserBalanceResponse getUserBalanceResponse)
      : super.completed(data: getUserBalanceResponse);

  /// Error state
  GetUserBalanceState.error(
    dynamic exception, {
    this.getUserBalanceResponse,
  }) : super.error(exception);
}
