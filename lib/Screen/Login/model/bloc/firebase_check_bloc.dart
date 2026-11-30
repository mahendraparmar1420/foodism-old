import 'package:foodism/Screen/Login/model/entity/login_phone_request.dart';
import 'package:foodism/Screen/Login/model/state/firebase_check_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/firebase_check_ds.dart';

class FirebaseCheckBloc extends BaseBloc {
  final _firebaseCheckDS = FirebaseCheckDS();

  final firebaseCheckState = PublishSubject<FireBaseCheckState>();

  void fireBaseCheckDS({required LoginPhoneRequest loginPhoneRequest}) {
    final result = _firebaseCheckDS
        .fireBaseCheckDS(loginPhoneRequest: loginPhoneRequest)
        .map((data) => FireBaseCheckState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FireBaseCheckState.error(error);
    }).startWith(FireBaseCheckState.loading());
    result.listen((event) {
      if (event.isError()) {
        firebaseCheckState.add(FireBaseCheckState.error(
          event.error,
          firebaseLoginCheckResponse: event.data,
        ));
      } else {
        firebaseCheckState.add(event);
      }
    });
  }

  @override
  void dispose() {
    firebaseCheckState.close();

    super.dispose();
  }
}
