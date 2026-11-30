/// File Name : me_state.dart
/// Created by: Aatman Shah
/// Created Date : 1-SEPT-2022
/// Purpose : for user profile state

import '../../../../base/base_ui_state.dart';
import '../entity/me_response.dart';

class MeState extends BaseUiState<MeResponse> {
  MeResponse? meResponse;

  MeState();

  /// Loading state
  MeState.loading() : super.loading();

  /// Completed state
  MeState.completed(MeResponse meResponse) : super.completed(data: meResponse);

  /// Error state
  MeState.error(
    dynamic exception, {
    this.meResponse,
  }) : super.error(exception);
}
