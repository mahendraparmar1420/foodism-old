/// File Name : chat_notification_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 20-Oct-2022
/// Purpose : Chat notification

import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../ds/chat_notification_ds.dart';
import '../state/chat_notification_state.dart';

class ChatNotificationBloc extends BaseBloc {
  final _chatNotificationDS = ChatNotificationDS();

  final chatNotificationState = PublishSubject<ChatNotificationState>();

  void chatNotificationDs({String? recId,String? msg, String? chatId,String? type}) {
    final result = _chatNotificationDS
        .chatNotificationDS(recId: recId,msg: msg,chatId: chatId,type: type)
        .map((data) => ChatNotificationState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ChatNotificationState.error(error);
    }).startWith(ChatNotificationState.loading());
    result.listen((event) {
      if (event.isError()) {
        chatNotificationState.add(ChatNotificationState.error(
          event.error,
          notificationResponse:event.data,
        ));
      } else {
        chatNotificationState.add(event);
      }
    });
  }

  @override
  void dispose() {
    chatNotificationState.close();

    super.dispose();
  }
}