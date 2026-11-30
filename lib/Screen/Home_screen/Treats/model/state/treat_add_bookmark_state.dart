/// File Name :treat_add_bookmark.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-DEC-2022
/// Purpose : Treat Add Bookmark State
import '../../../../../base/base_ui_state.dart';
import '../entity/treat_add_bookmark.dart';

class TreatAddBookMarkState extends BaseUiState<TreatAddResponse> {
  TreatAddResponse? treatAddResponse;

  TreatAddBookMarkState();

  /// Loading state
  TreatAddBookMarkState.loading() : super.loading();

  /// Completed state
  TreatAddBookMarkState.completed(TreatAddResponse treatAddResponse)
      : super.completed(data: treatAddResponse);

  /// Error state
  TreatAddBookMarkState.error(
    dynamic exception, {
    this.treatAddResponse,
  }) : super.error(exception);
}
