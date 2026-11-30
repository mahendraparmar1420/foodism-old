/// File Name :treat_view_count_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-Jan-2023
/// Purpose : Treat View Count State
import '../../../../../base/base_ui_state.dart';
import '../entity/treat_view_count_response.dart';

class TreatAddCountState extends BaseUiState<TreatViewCountResponse> {
  TreatViewCountResponse? treatViewCountResponse;

  TreatAddCountState();

  /// Loading state
  TreatAddCountState.loading() : super.loading();

  /// Completed state
  TreatAddCountState.completed(TreatViewCountResponse treatViewCountResponse)
      : super.completed(data: treatViewCountResponse);

  /// Error state
  TreatAddCountState.error(
    dynamic exception, {
    this.treatViewCountResponse,
  }) : super.error(exception);
}
