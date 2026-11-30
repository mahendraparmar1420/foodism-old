/// File Name :firebase_login_check_bloc.dart
/// Created by: Aatman Shah
/// Created Date : 5/2/2024
/// Purpose : Login With Firebase phone
import 'package:foodism/Screen/Login/model/ds/firebase_login_ds.dart';
import 'package:foodism/Screen/Login/model/entity/login_phone_request.dart';
import 'package:foodism/Screen/Login/model/state/firebaseLogin_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';

class FirebaseLoginBloc extends BaseBloc {
  final _firebaseLoginDS = FirebaseLoginDS();

  final firebaseLoginState = PublishSubject<FireBaseLoginState>();

  void fireBaseLoginDS({required LoginPhoneRequest loginPhoneRequest}) {
    final result = _firebaseLoginDS
        .fireBaseLoginDS(loginPhoneRequest: loginPhoneRequest)
        .map((data) => FireBaseLoginState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FireBaseLoginState.error(error);
    }).startWith(FireBaseLoginState.loading());
    result.listen((event) {
      if (event.isError()) {
        firebaseLoginState.add(FireBaseLoginState.error(
          event.error,
          firebaseLoginResponse: event.data,
        ));
      } else {
        firebaseLoginState.add(event);
      }
    });
  }

  @override
  void dispose() {
    firebaseLoginState.close();

    super.dispose();
  }
}
