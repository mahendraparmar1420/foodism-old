/// File Name :participate_list_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-Jan-2023
/// Purpose : Participate List State
import '../../../../../base/base_ui_state.dart';
import '../entity/participate_list_response.dart';

class ParticipateListState extends BaseUiState<ParticipateListResponse> {
  ParticipateListResponse? participateListResponse;

  ParticipateListState();

  /// Loading state
  ParticipateListState.loading() : super.loading();

  /// Completed state
  ParticipateListState.completed(ParticipateListResponse participateListResponse)
      : super.completed(data: participateListResponse);

  /// Error state
  ParticipateListState.error(
      dynamic exception, {
        this.participateListResponse,
      }) : super.error(exception);
}
