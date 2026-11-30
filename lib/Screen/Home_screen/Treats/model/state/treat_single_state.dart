/// File Name : treat_list_state.dart
/// Created by: Hardik Dangar
/// Created Date : 21-Nov-2022
/// Purpose :  treat list state
import '../../../../../base/base_ui_state.dart';
import '../entity/treat_single_response.dart';

class TreatSingleState extends BaseUiState<TreatSingleResponse> {
  TreatSingleResponse? treatSingleResponse;

  TreatSingleState();

  /// Loading state
  TreatSingleState.loading() : super.loading();

  /// Completed state
  TreatSingleState.completed(TreatSingleResponse treatSingleResponse)
      : super.completed(data: treatSingleResponse);

  /// Error state
  TreatSingleState.error(
    dynamic exception, {
    this.treatSingleResponse,
  }) : super.error(exception);
}
