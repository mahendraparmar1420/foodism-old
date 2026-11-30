/// File Name : upload_treat_state.dart
/// Created by: Hardik Dangar
/// Created Date : 18-Nov-2022
/// Purpose : upload treat state
import '../../../../../base/base_ui_state.dart';
import '../entity/upload_vlog_response.dart';

class UploadTreatState extends BaseUiState<UploadVlogResponse> {
  UploadVlogResponse? uploadVlogResponse;

  UploadTreatState();

  /// Loading state
  UploadTreatState.loading() : super.loading();

  /// Completed state
  UploadTreatState.completed(UploadVlogResponse addRecipeResponse)
      : super.completed(data: addRecipeResponse);

  /// Error state
  UploadTreatState.error(
    dynamic exception, {
    this.uploadVlogResponse,
  }) : super.error(exception);
}
