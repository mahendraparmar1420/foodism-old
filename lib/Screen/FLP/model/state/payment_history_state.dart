/// File Name : payment_history_state.dart
/// Created by: Aatman Shah
/// Created Date : 9-JAN-2022
/// Purpose : payment history state
import '../../../../base/base_ui_state.dart';
import '../entity/payment_history_response.dart';

class PaymentHistoryState extends BaseUiState<PaymentHistoryResponse> {
  PaymentHistoryResponse? paymentHistoryResponse;

  PaymentHistoryState();

  /// Loading state
  PaymentHistoryState.loading() : super.loading();

  /// Completed state
  PaymentHistoryState.completed(PaymentHistoryResponse paymentHistoryResponse)
      : super.completed(data: paymentHistoryResponse);

  /// Error state
  PaymentHistoryState.error(
    dynamic exception, {
    this.paymentHistoryResponse,
  }) : super.error(exception);
}
