/// File Name :firebase_login_check_bloc.dart
/// Created by: Aatman Shah
/// Created Date : 5/2/2024
/// Purpose : Login With Firebase phone
import 'package:foodism/Screen/Login/model/ds/firebaseSignup_ds.dart';
import 'package:foodism/Screen/Login/model/entity/firebase_signup_request.dart';
import 'package:foodism/Screen/Login/model/state/firebase_signup_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';

class FirebaseSignupBloc extends BaseBloc {
  final _firebaseSignupDS = FirebaseSignUpDS();

  final firebaseSignupState = PublishSubject<FireBaseSignupState>();

  void fireBaseSignupDS(
      {required FirebaseSignupRequest firebaseSignupRequest}) {
    final result = _firebaseSignupDS
        .fireBaseSignupDS(firebaseSignupRequest: firebaseSignupRequest)
        .map((data) => FireBaseSignupState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FireBaseSignupState.error(error);
    }).startWith(FireBaseSignupState.loading());
    result.listen((event) {
      if (event.isError()) {
        firebaseSignupState.add(FireBaseSignupState.error(
          event.error,
          firebaseSignupResponse: event.data,
        ));
      } else {
        firebaseSignupState.add(event);
      }
    });
  }

  @override
  void dispose() {
    firebaseSignupState.close();

    super.dispose();
  }
}
