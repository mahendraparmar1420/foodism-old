/// File Name : host_event_state.dart
/// Created by: Aatman Shah
/// Created Date : 9-SEPT-2022
/// Purpose : Host Event state

import 'package:foodism/Screen/Host%20Events/entity/host_event_response.dart';

import '../../../base/base_ui_state.dart';

class HostEventState extends BaseUiState<HostEventResponse> {
  HostEventResponse? hostEventResponse;

  HostEventState();

  /// Loading state
  HostEventState.loading() : super.loading();

  /// Completed state
  HostEventState.completed(HostEventResponse hostEventResponse)
      : super.completed(data: hostEventResponse);

  /// Error state
  HostEventState.error(
      dynamic exception, {
        this.hostEventResponse,
      }) : super.error(exception);
}