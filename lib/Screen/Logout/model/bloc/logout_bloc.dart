import 'package:foodism/Screen/Account/model/ds/me_ds.dart';
import 'package:foodism/Screen/Logout/model/ds/logout_ds.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../state/logout_state.dart';

/// File Name :logout_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 13-OCT-2022
/// Purpose : LogOut Bloc

class LogOutBloc extends BaseBloc {
  final _logOutDs = LogOutDS();

  final logOutState = PublishSubject<LogOutState>();

  void logOut() {
    final result = _logOutDs.logOutDS()
        .map((data) => LogOutState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return LogOutState.error(error);
    }).startWith(LogOutState.loading());

    result.listen((event) {
      if (event.isError()) {
        logOutState
            .add(LogOutState.error(event.error, logoutResponse:  event.data));
      } else {
        logOutState.add(event);
      }
    });
  }

  @override
  void dispose() {
    logOutState.close();

    super.dispose();
  }
}
