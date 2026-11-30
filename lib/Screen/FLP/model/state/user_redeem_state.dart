/// File Name : user_redeem_state.dart
/// Created by: Hardik Dangar
/// Created Date : 6-JAN-2023
/// Purpose : user redeem point
import '../../../../base/base_ui_state.dart';
import '../entity/user_redeem_response.dart';

class UserRedeemState extends BaseUiState<UserRedeemResponse> {
  UserRedeemResponse? userRedeemResponse;

  UserRedeemState();

  /// Loading state
  UserRedeemState.loading() : super.loading();

  /// Completed state
  UserRedeemState.completed(UserRedeemResponse userRedeemResponse)
      : super.completed(data: userRedeemResponse);

  /// Error state
  UserRedeemState.error(
    dynamic exception, {
    this.userRedeemResponse,
  }) : super.error(exception);
}
