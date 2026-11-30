/// File Name : foodism_point_redeemed_history_state.dart
/// Created by: Hardik Dangar
/// Created Date : 9-JAN-2022
/// Purpose : foodism point redeemed history list
import '../../../../base/base_ui_state.dart';
import '../entity/foodism_point_redeemed_history_response.dart';

class RedeemPointHistoryListState
    extends BaseUiState<FoodismPointRedeemedHistoryResponse> {
  FoodismPointRedeemedHistoryResponse? historyResponse;

  RedeemPointHistoryListState();

  /// Loading state
  RedeemPointHistoryListState.loading() : super.loading();

  /// Completed state
  RedeemPointHistoryListState.completed(
      FoodismPointRedeemedHistoryResponse foodismPointRedeemedHistoryResponse)
      : super.completed(data: foodismPointRedeemedHistoryResponse);

  /// Error state
  RedeemPointHistoryListState.error(
    dynamic exception, {
    this.historyResponse,
  }) : super.error(exception);
}
