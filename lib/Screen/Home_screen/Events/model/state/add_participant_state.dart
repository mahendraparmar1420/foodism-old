/// File Name : add_recipe_state.dart
/// Created by: Hardik Dangar
/// Created Date : 17-SEPT-2022
/// Purpose : Add Participant state

import '../../../../../base/base_ui_state.dart';
import '../entity/add_participant_response.dart';

class AddParticipantState extends BaseUiState<AddParticipantResponse> {
  AddParticipantResponse? participantResponse;

  AddParticipantState();

  /// Loading state
  AddParticipantState.loading() : super.loading();

  /// Completed state
  AddParticipantState.completed(AddParticipantResponse participantResponse)
      : super.completed(data: participantResponse);

  /// Error state
  AddParticipantState.error(
      dynamic exception, {
        this.participantResponse,
      }) : super.error(exception);
}