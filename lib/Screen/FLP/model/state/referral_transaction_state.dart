/// File Name : referral_transaction_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 28-OCT-2022
/// Purpose : for Getting Referral Transaction List
import '../../../../base/base_ui_state.dart';
import '../entity/referral_transaction_response.dart';

class ReferralTransactionState extends BaseUiState<UserTransaction> {
  UserTransaction? userTransaction;

  ReferralTransactionState();

  /// Loading state
  ReferralTransactionState.loading() : super.loading();

  /// Completed state
  ReferralTransactionState.completed(UserTransaction userTransaction)
      : super.completed(data: userTransaction);

  /// Error state
  ReferralTransactionState.error(
    dynamic exception, {
    this.userTransaction,
  }) : super.error(exception);
}
