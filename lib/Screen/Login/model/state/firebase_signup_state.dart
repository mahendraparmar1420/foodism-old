import 'package:foodism/Screen/Login/model/entity/firebase_signup_response.dart';
import 'package:foodism/Screen/Login/model/entity/signup_response.dart';

import '../../../../base/base_ui_state.dart';
import '../entity/firebaseLogin_response.dart';

/// File Name :firebaseLoginCheck.dart
/// Created by: Aatman shah
/// Created Date : 5/2/2024
/// Purpose :for firebase login state

class FireBaseSignupState extends BaseUiState<FirebaseSignupResponse> {
  FirebaseSignupResponse? firebaseSignupResponse;

  FireBaseSignupState();

  /// Loading state
  FireBaseSignupState.loading() : super.loading();

  /// Completed state
  FireBaseSignupState.completed(FirebaseSignupResponse firebaseSignupResponse)
      : super.completed(data: firebaseSignupResponse);

  /// Error state
  FireBaseSignupState.error(
      dynamic exception, {
        this.firebaseSignupResponse,
      }) : super.error(exception);
}
