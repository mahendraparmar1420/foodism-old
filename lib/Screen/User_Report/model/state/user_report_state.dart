/// File Name : user_report_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 13-SEPT-2022
/// Purpose : For Block User state
import '../../../../base/base_ui_state.dart';
import '../entity/user_report_response.dart';

class UserReportState extends BaseUiState<UserReportResponse> {
  UserReportResponse? userReportResponse;

  UserReportState();

  /// Loading state
  UserReportState.loading() : super.loading();

  /// Completed state
  UserReportState.completed(UserReportResponse userReportResponse)
      : super.completed(data: userReportResponse);

  /// Error state
  UserReportState.error(
    dynamic exception, {
    this.userReportResponse,
  }) : super.error(exception);
}
