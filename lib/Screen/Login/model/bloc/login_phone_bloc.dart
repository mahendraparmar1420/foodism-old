/// File Name :login_phone_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 01-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Login/model/entity/login_phone_request.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/login_phone_ds.dart';
import '../state/login_bloc_state.dart';


class LoginPhoneBloc extends BaseBloc {
  final _loginDS = LoginPhoneDS();

  final loginState = PublishSubject<LoginBlocState>();

  void loginPhoneDS({required LoginPhoneRequest loginPhoneRequest}) {
    final result = _loginDS
        .loginPhoneDS(loginPhoneRequest: loginPhoneRequest)
        .map((data) => LoginBlocState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return LoginBlocState.error(error);
    }).startWith(LoginBlocState.loading());
    result.listen((event) {
      if (event.isError()) {
        loginState.add(LoginBlocState.error(
          event.error,
          loginPhoneResponse:  event.data,
        ));
      } else {
        loginState.add(event);
      }
    });
  }

  @override
  void dispose() {
    loginState.close();

    super.dispose();
  }
}
