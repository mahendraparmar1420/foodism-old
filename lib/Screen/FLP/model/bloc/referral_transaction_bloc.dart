/// File Name :referral_transaction_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 28-OCT-2022
/// Purpose : User Bank Add Bloc
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/referral_transaction_ds.dart';
import '../state/referral_transaction_state.dart';

class ReferralTransactionBloc extends BaseBloc {
  final _userTransactionDs = ReferralTransactionDS();

  final referralState = PublishSubject<ReferralTransactionState>();

  void referTransactionDS() {
    final result = _userTransactionDs
        .referralTransactionDS()
        .map((data) => ReferralTransactionState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ReferralTransactionState.error(error);
    }).startWith(ReferralTransactionState.loading());

    result.listen((event) {
      if (event.isError()) {
        referralState.add(ReferralTransactionState.error(event.error,
            userTransaction: event.userTransaction));
      } else {
        referralState.add(event);
      }
    });
  }

  @override
  void dispose() {
    referralState.close();
    super.dispose();
  }
}
