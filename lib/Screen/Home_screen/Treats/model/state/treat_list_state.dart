/// File Name : treat_list_state.dart
/// Created by: Hardik Dangar
/// Created Date : 21-Nov-2022
/// Purpose :  treat list state
import '../../../../../base/base_ui_state.dart';
import '../entity/vlog_list_reponse.dart';

class treatListState extends BaseUiState<TreatListResponse> {
  TreatListResponse? treatListResponse;

  treatListState();

  /// Loading state
  treatListState.loading() : super.loading();

  /// Completed state
  treatListState.completed(TreatListResponse treatListResponse)
      : super.completed(data: treatListResponse);

  /// Error state
  treatListState.error(
    dynamic exception, {
    this.treatListResponse,
  }) : super.error(exception);
}
