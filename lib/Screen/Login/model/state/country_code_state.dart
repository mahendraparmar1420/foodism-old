import 'package:foodism/Screen/Login/model/entity/country_code_response.dart';
import 'package:foodism/Screen/Login/model/entity/signup_response.dart';

import '../../../../base/base_ui_state.dart';

/// File Name :country_code_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-OCT-2022
/// Purpose :for getting Country Code


class CountryCodeState extends BaseUiState<CountryCodeResponse> {
  CountryCodeResponse? countryCodeResponse;

  CountryCodeState();

  /// Loading state
  CountryCodeState.loading() : super.loading();

  /// Completed state
  CountryCodeState.completed(CountryCodeResponse countryCodeResponse)
      : super.completed(data: countryCodeResponse);

  /// Error state
  CountryCodeState.error(
      dynamic exception, {
        this.countryCodeResponse,
      }) : super.error(exception);
}