import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/bank_add_ds.dart';
import '../entity/bank_add_request.dart';
import '../state/bank_add_state.dart';

/// File Name :bank_Add_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 28-OCT-2022
/// Purpose : User Bank Add Bloc

class UserBankAddBloc extends BaseBloc {
  final _bankAddDs = UserBankAddDS();

  final bankState = PublishSubject<UserBankAddState>();

  void userBankListDS({required UserBankAddRequest userBankAddRequest}) {
    final result = _bankAddDs
        .userBankAddDS(userBankAddRequest: userBankAddRequest)
        .map((data) => UserBankAddState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserBankAddState.error(error);
    }).startWith(UserBankAddState.loading());

    result.listen((event) {
      if (event.isError()) {
        bankState.add(UserBankAddState.error(event.error,
            userBankAddResponse: event.userBankAddResponse));
      } else {
        bankState.add(event);
      }
    });
  }

  @override
  void dispose() {
    bankState.close();
    super.dispose();
  }
}
