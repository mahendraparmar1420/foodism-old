/// File Name :changePrimary_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-OCT-2022
/// Purpose : Change Primary Account Bloc

import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/changePrimary_ds.dart';
import '../state/changePrimary_state.dart';



class ChangePrimaryAccountBloc extends BaseBloc {
  final _changePrimaryDS = ChangePrimaryDS();

  final changeAccountState = PublishSubject<ChangePrimaryState>();

  void userBankListDS({required String bankId}) {
    final result = _changePrimaryDS.changePrimaryDS(bankId: bankId)
        .map((data) => ChangePrimaryState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ChangePrimaryState.error(error);
    }).startWith(ChangePrimaryState.loading());

    result.listen((event) {
      if (event.isError()) {
        changeAccountState.add(ChangePrimaryState.error(event.error, changePrimaryResponse: event.changePrimaryResponse));
      } else {
        changeAccountState.add(event);
      }
    });
  }

  @override
  void dispose() {
    changeAccountState.close();
    super.dispose();
  }
}
