/// File Name : payment_history_bloc.dart
/// Created by: Aatman Shah
/// Created Date : 9-JAN-2022
/// Purpose : payment history bloc


import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../ds/payment_history_ds.dart';
import '../state/payment_history_state.dart';

class PaymentHistoryBloc extends BaseBloc {
  final _paymentHistoryDs = PaymentHistoryDS();

  final paymentHistoryState = PublishSubject<PaymentHistoryState>();

  void paymentHistoryDS() {
    final result = _paymentHistoryDs.paymentHistoryDS()
        .map((data) => PaymentHistoryState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return PaymentHistoryState.error(error);
    }).startWith(PaymentHistoryState.loading());

    result.listen((event) {
      if (event.isError()) {
        paymentHistoryState.add(PaymentHistoryState.error(event.error, paymentHistoryResponse:event.paymentHistoryResponse));
      } else {
        paymentHistoryState.add(event);
      }
    });
  }

  @override
  void dispose() {
    paymentHistoryState.close();
    super.dispose();
  }
}
