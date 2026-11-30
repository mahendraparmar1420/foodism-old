/// File Name :user_profile_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 14-September-2022
/// Purpose : View Another USer Profile state
import '../../../../../base/base_ui_state.dart';
import '../entity/user_profile_following_response.dart';

class UserProfileFollowState extends BaseUiState<ProfileFollowResponse> {
  ProfileFollowResponse? profileFollowResponse;

  UserProfileFollowState();

  /// Loading state
  UserProfileFollowState.loading() : super.loading();

  /// Completed state
  UserProfileFollowState.completed(ProfileFollowResponse profileFollowResponse)
      : super.completed(data: profileFollowResponse);

  /// Error state
  UserProfileFollowState.error(
    dynamic exception, {
    this.profileFollowResponse,
  }) : super.error(exception);
}
