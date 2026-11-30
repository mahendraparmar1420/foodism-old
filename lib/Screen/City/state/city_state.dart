import '../../../base/base_ui_state.dart';
import '../entity/city_response.dart';

class CityState extends BaseUiState<CityResponse> {
    CityResponse? cityResponse;

  CityState();

  /// Loading state
  CityState.loading() : super.loading();

  /// Completed state
  CityState.completed(CityResponse cityResponse) : super.completed(data: cityResponse);

  /// Error state
  CityState.error(
      dynamic exception, {
        this.cityResponse,
      }) : super.error(exception);
}