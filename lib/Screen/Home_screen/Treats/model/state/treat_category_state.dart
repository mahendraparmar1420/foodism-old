/// File Name :treat_category_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 12-JAN-2023
/// Purpose : Treat Category State
import '../../../../../base/base_ui_state.dart';
import '../entity/treat_category_entity.dart';

class TreatCategoryState extends BaseUiState<TreatCategoryResponse> {
  TreatCategoryResponse? treatCategoryResponse;

  TreatCategoryState();

  /// Loading state
  TreatCategoryState.loading() : super.loading();

  /// Completed state
  TreatCategoryState.completed(TreatCategoryResponse treatCategoryResponse)
      : super.completed(data: treatCategoryResponse);

  /// Error state
  TreatCategoryState.error(
    dynamic exception, {
    this.treatCategoryResponse,
  }) : super.error(exception);
}
