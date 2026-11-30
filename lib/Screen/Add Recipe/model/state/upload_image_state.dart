/// File Name : upload_image_state.dart
/// Created by: Hardik Dangar
/// Created Date : 15-SEPT-2022
/// Purpose : Upload Image state

import '../../../../base/base_ui_state.dart';
import '../entity/upload_image_response.dart';


class UploadImageState extends BaseUiState<uploadImageResponse> {
  uploadImageResponse? imageResponse;

  UploadImageState();

  /// Loading state
  UploadImageState.loading() : super.loading();

  /// Completed state
  UploadImageState.completed(uploadImageResponse imageResponse)
      : super.completed(data: imageResponse);

  /// Error state
  UploadImageState.error(
      dynamic exception, {
        this.imageResponse,
      }) : super.error(exception);
}