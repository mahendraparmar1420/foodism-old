/// File Name :googleSignIn_bloc.dart
/// Created by: Aatman shah
/// Created Date : 14-SEPT-2022
/// Purpose :for Google SignIn bloc

import 'package:foodism/Screen/Login/model/ds/googleSignIn_ds.dart';
import 'package:foodism/Screen/Login/model/state/googleSignIn_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../entity/googleSignin_request.dart';



class GoogleSignInBloc extends BaseBloc {
  final _googleSignInDs = GoogleSignInDS();

  final googleSignInState = PublishSubject<GoogleSignInState>();

  void googleDs({required GoogleSignInRequest googleSignInRequest}) {
    final result = _googleSignInDs
        .googleSignInDs(googleSignInRequest: googleSignInRequest)
        .map((data) => GoogleSignInState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return GoogleSignInState.error(error);
    }).startWith(GoogleSignInState.loading());
    result.listen((event) {
      if (event.isError()) {
        googleSignInState.add(GoogleSignInState.error(
          event.error,
          googleSignInResponse: event.data,
        ));
      } else {
        googleSignInState.add(event);
      }
    });
  }

  @override
  void dispose() {
    googleSignInState.close();

    super.dispose();
  }
}
