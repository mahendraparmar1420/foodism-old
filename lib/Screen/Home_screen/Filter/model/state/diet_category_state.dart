/// File Name :diet_category_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 03-September-2022
/// Purpose : Diet Category State
import 'package:foodism/Screen/Home_screen/Filter/model/entity/diet_category_response.dart';

import '../../../../../base/base_ui_state.dart';

class DietCategoryState extends BaseUiState<DietCategoryResponse> {
  DietCategoryResponse? dietCategoryResponse;

  DietCategoryState();

  /// Loading state
  DietCategoryState.loading() : super.loading();

  /// Completed state
  DietCategoryState.completed(DietCategoryResponse dietCategoryResponse)
      : super.completed(data: dietCategoryResponse);

  /// Error state
  DietCategoryState.error(
    dynamic exception, {
    this.dietCategoryResponse,
  }) : super.error(exception);
}
