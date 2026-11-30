/// File Name :language_state.dart
/// Created by: Aatman Shah
/// Created Date : 07-September-2022
/// Purpose : Language State

import '../../../../../base/base_ui_state.dart';
import '../entity/language_response.dart';

class LanguageState extends BaseUiState<LanguageResponse> {
  LanguageResponse? languageResponse;

  LanguageState();

  /// Loading state
  LanguageState.loading() : super.loading();

  /// Completed state
  LanguageState.completed(LanguageResponse languageResponse)
      : super.completed(data: languageResponse);

  /// Error state
  LanguageState.error(
      dynamic exception, {
        this.languageResponse,
      }) : super.error(exception);
}