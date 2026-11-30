/// File Name :treat_add_reaction_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-Jan-2023
/// Purpose : Treat View Count State
import '../../../../../base/base_ui_state.dart';
import '../entity/treat_add_reaction_response.dart';

class TreatAddReactionState extends BaseUiState<TreatAddReactionResponse> {
  TreatAddReactionResponse? treatAddReactionResponse;

  TreatAddReactionState();

  /// Loading state
  TreatAddReactionState.loading() : super.loading();

  /// Completed state
  TreatAddReactionState.completed(
      TreatAddReactionResponse treatAddReactionResponse)
      : super.completed(data: treatAddReactionResponse);

  /// Error state
  TreatAddReactionState.error(
    dynamic exception, {
    this.treatAddReactionResponse,
  }) : super.error(exception);
}
