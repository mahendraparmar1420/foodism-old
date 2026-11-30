/// File Name : serving_type_state.dart
/// Created by: Hardik Dangar
/// Created Date : 21-September-2022
/// Purpose : Serving Type State


import '../../../../../base/base_ui_state.dart';
import '../entity/serving_type_response.dart';


class ServingTypeState extends BaseUiState<ServingTypeResponse> {
  ServingTypeResponse? servingTypeResponse;

  ServingTypeState();

  /// Loading state
  ServingTypeState.loading() : super.loading();

  /// Completed state
  ServingTypeState.completed(ServingTypeResponse servingTypeResponse)
      : super.completed(data: servingTypeResponse);

  /// Error state
  ServingTypeState.error(
      dynamic exception, {
        this.servingTypeResponse,
      }) : super.error(exception);
}
