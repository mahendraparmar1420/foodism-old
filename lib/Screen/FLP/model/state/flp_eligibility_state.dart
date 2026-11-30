/// File Name : flp_eligibility_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 07-NOV-2022
/// Purpose : for getting FLP Eligibility Bloc
import '../../../../base/base_ui_state.dart';
import '../entity/flp_eligibility_response.dart';

class FLPEligibilityState extends BaseUiState<FLPEligibilityResponse> {
  FLPEligibilityResponse? flpEligibilityResponse;

  FLPEligibilityState();

  /// Loading state
  FLPEligibilityState.loading() : super.loading();

  /// Completed state
  FLPEligibilityState.completed(FLPEligibilityResponse flpEligibilityResponse)
      : super.completed(data: flpEligibilityResponse);

  /// Error state
  FLPEligibilityState.error(
    dynamic exception, {
    this.flpEligibilityResponse,
  }) : super.error(exception);
}
