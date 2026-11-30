/// File Name :dish_type_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 03-September-2022
/// Purpose : Dish Type State
import 'package:foodism/Screen/Home_screen/Filter/model/entity/dish_type_response.dart';

import '../../../../../base/base_ui_state.dart';

class DishTypeState extends BaseUiState<DishSortResponse> {
  DishSortResponse? dishTypeResponse;

  DishTypeState();

  /// Loading state
  DishTypeState.loading() : super.loading();

  /// Completed state
  DishTypeState.completed(DishSortResponse dishTypeResponse)
      : super.completed(data: dishTypeResponse);

  /// Error state
  DishTypeState.error(
    dynamic exception, {
    this.dishTypeResponse,
  }) : super.error(exception);
}
