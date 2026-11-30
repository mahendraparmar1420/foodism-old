
import '../../../../base/base_ui_state.dart';
import '../entity/redeem_response.dart';

class RedeemState extends BaseUiState<RedeemResponse> {
  RedeemResponse? redeemResponse;

  RedeemState();

  /// Loading state
  RedeemState.loading() : super.loading();

  /// Completed state
  RedeemState.completed(RedeemResponse redeemResponse) : super.completed(data: redeemResponse);

  /// Error state
  RedeemState.error(
      dynamic exception, {
        this.redeemResponse,
      }) : super.error(exception);
}