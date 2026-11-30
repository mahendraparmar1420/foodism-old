import 'package:foodism/Screen/Login/model/entity/signup_response.dart';

import '../../../../base/base_ui_state.dart';
import '../entity/firebaseLogin_response.dart';

/// File Name :firebaseLoginCheck.dart
/// Created by: Aatman shah
/// Created Date : 5/2/2024
/// Purpose :for firebase login state

class FireBaseLoginState extends BaseUiState<FirebaseLoginResponse> {
  FirebaseLoginResponse? firebaseLoginResponse;

  FireBaseLoginState();

  /// Loading state
  FireBaseLoginState.loading() : super.loading();

  /// Completed state
  FireBaseLoginState.completed(FirebaseLoginResponse firebaseLoginResponse)
      : super.completed(data: firebaseLoginResponse);

  /// Error state
  FireBaseLoginState.error(
    dynamic exception, {
    this.firebaseLoginResponse,
  }) : super.error(exception);
}
