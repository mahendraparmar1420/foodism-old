/// File Name :cuisine_preference_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 03-September-2022
/// Purpose : Cuisine Preferences State
import 'package:foodism/Screen/Home_screen/Filter/model/entity/cuisine_preference_response.dart';

import '../../../../../base/base_ui_state.dart';

class CuisinesPreferenceState extends BaseUiState<CuisinesPreferenceResponse> {
  CuisinesPreferenceResponse? cuisinesTypeResponse;

  CuisinesPreferenceState();

  /// Loading state
  CuisinesPreferenceState.loading() : super.loading();

  /// Completed state
  CuisinesPreferenceState.completed(CuisinesPreferenceResponse cuisinesTypeResponse)
      : super.completed(data: cuisinesTypeResponse);

  /// Error state
  CuisinesPreferenceState.error(
    dynamic exception, {
    this.cuisinesTypeResponse,
  }) : super.error(exception);
}
