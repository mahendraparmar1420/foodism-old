import 'package:foodism/Screen/Login/model/ds/signup_ds.dart';
import 'package:foodism/Screen/Login/model/entity/signup_request.dart';
import 'package:foodism/Screen/Login/model/state/signup_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';

/// File Name :signup_bloc.dart
/// Created by: Aatman shah
/// Created Date : 06-SEPT-2022
/// Purpose :for signup bloc

class SignupBloc extends BaseBloc {
  final _signupDS = SignupDS();

  final signupState = PublishSubject<SignupBlocState>();

  void signupDS({required SignupRequest signupRequest}) {
    final result = _signupDS
        .signupDS(signupRequest: signupRequest)
        .map((data) => SignupBlocState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return SignupBlocState.error(error);
    }).startWith(SignupBlocState.loading());
    result.listen((event) {
      if (event.isError()) {
        signupState.add(SignupBlocState.error(
          event.error,
          signupResponse: event.data,
        ));
      } else {
        signupState.add(event);
      }
    });
  }

  @override
  void dispose() {
    signupState.close();

    super.dispose();
  }
}
