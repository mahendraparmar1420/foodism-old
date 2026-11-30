/// File Name :treat_add_bookmark.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-DEC-2022
/// Purpose : Treat Remove Bookmark State
import '../../../../../base/base_ui_state.dart';
import '../entity/treat_remove_bookmark.dart';

class TreatRemoveBookMarkState extends BaseUiState<TreatRemoveResponse> {
  TreatRemoveResponse? treatRemoveResponse;

  TreatRemoveBookMarkState();

  /// Loading state
  TreatRemoveBookMarkState.loading() : super.loading();

  /// Completed state
  TreatRemoveBookMarkState.completed(TreatRemoveResponse treatRemoveResponse)
      : super.completed(data: treatRemoveResponse);

  /// Error state
  TreatRemoveBookMarkState.error(
    dynamic exception, {
    this.treatRemoveResponse,
  }) : super.error(exception);
}
