/// File Name :notification_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 20-DECEMBER-2022
/// Purpose : Notification List
import 'package:foodism/Screen/Notification/Model/ds/notification_list_ds.dart';
import 'package:foodism/Screen/Notification/Model/entity/notification_list_request.dart';
import 'package:foodism/Screen/Notification/Model/state/notification_list_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class NotificationListBloc extends BaseBloc {
  final _notificationListDS = NotificationListDS();

  final notificationState = PublishSubject<NotificationListState>();

  void recipeListDS({required NotificationListRequest notificationListRequest}) {
    final result = _notificationListDS
        .notificationListDS(notificationListRequest: notificationListRequest)
        .map((data) => NotificationListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return NotificationListState.error(error);
    }).startWith(NotificationListState.loading());
    result.listen((event) {
      if (event.isError()) {
        notificationState.add(NotificationListState.error(
          event.error,
          notificationListResponse:  event.data,
        ));
      } else {
        notificationState.add(event);
      }
    });
  }

  @override
  void dispose() {
    notificationState.close();

    super.dispose();
  }
}
