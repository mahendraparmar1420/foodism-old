/// File Name :login_email_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 22-September-2022
/// Purpose : Login With Email

import 'package:foodism/Screen/Login/model/entity/email_request.dart';
import 'package:foodism/Screen/Login/model/state/email_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../ds/email_ds.dart';


class LoginEmailBloc extends BaseBloc {
  final _loginEmailDS = LoginEmailDS();

  final loginEmailState = PublishSubject<LoginEmailState>();

  void loginEmailDS({required LoginEmailRequest loginEmailRequest}) {
    final result = _loginEmailDS
        .loginEmailDS(loginEmailRequest: loginEmailRequest)
        .map((data) => LoginEmailState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return LoginEmailState.error(error);
    }).startWith(LoginEmailState.loading());
    result.listen((event) {
      if (event.isError()) {
        loginEmailState.add(LoginEmailState.error(
          event.error,
          emailLoginResponse:   event.data,
        ));
      } else {
        loginEmailState.add(event);
      }
    });
  }

  @override
  void dispose() {
    loginEmailState.close();

    super.dispose();
  }
}
