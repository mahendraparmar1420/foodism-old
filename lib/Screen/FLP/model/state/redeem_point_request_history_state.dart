/// File Name : redeem_point_request_history_list_state.dart
/// Created by: Hardik Dangar
/// Created Date : 6-JAN-2022
/// Purpose : redeem point request history list
import '../../../../base/base_ui_state.dart';
import '../entity/redeem_point_request_history_response.dart';

class RedeemPointRequestHistoryListState
    extends BaseUiState<UserRedeemRequestListingResponse> {
  UserRedeemRequestListingResponse? requestListingResponse;

  RedeemPointRequestHistoryListState();

  /// Loading state
  RedeemPointRequestHistoryListState.loading() : super.loading();

  /// Completed state
  RedeemPointRequestHistoryListState.completed(
      UserRedeemRequestListingResponse userBankListResponse)
      : super.completed(data: userBankListResponse);

  /// Error state
  RedeemPointRequestHistoryListState.error(
    dynamic exception, {
    this.requestListingResponse,
  }) : super.error(exception);
}
