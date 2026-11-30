/// File Name :unit_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 07-Sept-2022
/// Purpose : Unit State
import 'package:foodism/Screen/Home_screen/Filter/model/entity/dish_type_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/unit_response.dart';

import '../../../../../base/base_ui_state.dart';

class UnitState extends BaseUiState<UnitResponse> {
  UnitResponse? unitResponse;

  UnitState();

  /// Loading state
  UnitState.loading() : super.loading();

  /// Completed state
  UnitState.completed(UnitResponse unitResponse)
      : super.completed(data: unitResponse);

  /// Error state
  UnitState.error(
      dynamic exception, {
        this.unitResponse,
      }) : super.error(exception);
}
