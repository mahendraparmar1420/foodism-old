import 'package:foodism/Screen/User_Report/model/ds/user_report_ds.dart';
import 'package:foodism/Screen/User_Report/model/entity/user_report_request.dart';
import 'package:foodism/Screen/User_Report/model/state/user_report_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';

class UserReportBloc extends BaseBloc {
  final _userReportDs = UserReportDs();

  final userReportState = PublishSubject<UserReportState>();

  void userReport({required UserReportRequest userReportRequest}) {
    final result = _userReportDs
        .userReportDs(userReportRequest: userReportRequest)
        .map((data) => UserReportState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserReportState.error(error);
    }).startWith(UserReportState.loading());

    result.listen((event) {
      if (event.isError()) {
        userReportState.add(UserReportState.error(
            event.error,
            userReportResponse: event.userReportResponse
        ),
        );
      } else {
        userReportState.add(event);
      }
    });
  }
}
