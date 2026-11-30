import 'package:foodism/Screen/Login/model/entity/firebase_check_response.dart';
import 'package:foodism/Screen/Login/model/entity/signup_response.dart';

import '../../../../base/base_ui_state.dart';
import '../entity/firebaseLogin_response.dart';

/// File Name :firebaseLoginCheck.dart
/// Created by: Aatman shah
/// Created Date : 5/2/2024
/// Purpose :for firebase login state

class FireBaseCheckState extends BaseUiState<FirebaseLoginCheckResponse> {
  FirebaseLoginCheckResponse? firebaseLoginCheckResponse;

  FireBaseCheckState();

  /// Loading state
  FireBaseCheckState.loading() : super.loading();

  /// Completed state
  FireBaseCheckState.completed(
      FirebaseLoginCheckResponse firebaseLoginCheckResponse)
      : super.completed(data: firebaseLoginCheckResponse);

  /// Error state
  FireBaseCheckState.error(
      dynamic exception, {
        this.firebaseLoginCheckResponse,
      }) : super.error(exception);
}
