/// File Name :user_profile_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 14-September-2022
/// Purpose : View Another USer Profile state
import 'package:foodism/Screen/Profile%20View/model/entity/user_profile_subscribe_response.dart';

import '../../../../../base/base_ui_state.dart';

class UserProfileSubscribeState extends BaseUiState<ProfileSubscribeResponse> {
  ProfileSubscribeResponse? profileSubscribeResponse;

  UserProfileSubscribeState();

  /// Loading state
  UserProfileSubscribeState.loading() : super.loading();

  /// Completed state
  UserProfileSubscribeState.completed(
      ProfileSubscribeResponse profileSubscribeResponse)
      : super.completed(data: profileSubscribeResponse);

  /// Error state
  UserProfileSubscribeState.error(
    dynamic exception, {
    this.profileSubscribeResponse,
  }) : super.error(exception);
}
