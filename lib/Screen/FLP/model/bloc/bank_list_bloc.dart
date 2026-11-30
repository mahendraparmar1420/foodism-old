import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/bank_list_ds.dart';
import '../state/bank_list_state.dart';

/// File Name :bank_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 27-OCT-2022
/// Purpose : User Bank List Bloc

class UserBankListBloc extends BaseBloc {
  final _bankListDs = UserBankListDS();

  final bankState = PublishSubject<UserBankListState>();

  void userBankListDS() {
    final result = _bankListDs.ViewProfileDs()
        .map((data) => UserBankListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserBankListState.error(error);
    }).startWith(UserBankListState.loading());

    result.listen((event) {
      if (event.isError()) {
        bankState.add(UserBankListState.error(event.error,
            userBankListResponse: event.userBankListResponse));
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
