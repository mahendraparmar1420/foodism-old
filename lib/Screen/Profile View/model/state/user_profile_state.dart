/// File Name :user_profile_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 14-September-2022
/// Purpose : View Another USer Profile state
import 'package:foodism/Screen/Account/model/entity/me_response.dart';

import '../../../../../base/base_ui_state.dart';

class UserProfileState extends BaseUiState<MeResponse> {
  MeResponse? meResponse;

  UserProfileState();

  /// Loading state
  UserProfileState.loading() : super.loading();

  /// Completed state
  UserProfileState.completed(MeResponse meResponse)
      : super.completed(data: meResponse);

  /// Error state
  UserProfileState.error(
    dynamic exception, {
    this.meResponse,
  }) : super.error(exception);
}
