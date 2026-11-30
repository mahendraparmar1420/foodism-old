/// File Name :notification_read_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 20-DECEMBER-2022
/// Purpose : Notification Read

import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/notifiaction_read_ds.dart';
import '../entity/notification_read_request.dart';
import '../state/notification_read_state.dart';

class NotificationReadBloc extends BaseBloc {
  final _notificationListDS = NotificationReadDS();

  final notificationState = PublishSubject<NotificationReadState>();

  void recipeListDS({required String id,required NotificationReadRequest notificationReadRequest}) {
    final result = _notificationListDS
        .notificationReadDS(id: id,notificationReadRequest: notificationReadRequest)
        .map((data) => NotificationReadState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return NotificationReadState.error(error);
    }).startWith(NotificationReadState.loading());
    result.listen((event) {
      if (event.isError()) {
        notificationState.add(NotificationReadState.error(
          event.error,
          notificationReadResponse: event.data,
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
