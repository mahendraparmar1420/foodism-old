/// File Name :getUserBalance_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-OCT-2022
/// Purpose : User Bank Add Bloc

import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/getUserBalance_ds.dart';
import '../state/getUserBalance_State.dart';



class UserBalanceBloc extends BaseBloc {
  final _getUserBalanceDs = GetUSerBalanceDS();

  final getUserBalanceState = PublishSubject<GetUserBalanceState>();

  void getUserBalanceDS() {
    final result = _getUserBalanceDs.getUserBalanceDS()
        .map((data) => GetUserBalanceState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return GetUserBalanceState.error(error);
    }).startWith(GetUserBalanceState.loading());

    result.listen((event) {
      if (event.isError()) {
        getUserBalanceState.add(GetUserBalanceState.error(event.error, getUserBalanceResponse: event.getUserBalanceResponse));
      } else {
        getUserBalanceState.add(event);
      }
    });
  }

  @override
  void dispose() {
    getUserBalanceState.close();
    super.dispose();
  }
}
