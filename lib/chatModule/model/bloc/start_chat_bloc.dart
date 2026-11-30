/// File Name : start_chat_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 19-Oct-2022
/// Purpose : Start Chat

import 'package:foodism/chatModule/model/ds/start_chat_ds.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../state/start_chat_state.dart';

class StartChatBloc extends BaseBloc {
  final _startChatDS = StartChatDS();

  final startChatState = PublishSubject<StartChatState>();

  void startChatDs({String? recId}) {
    final result = _startChatDS
        .chatStartDS(recId: recId)
        .map((data) => StartChatState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return StartChatState.error(error);
    }).startWith(StartChatState.loading());
    result.listen((event) {
      if (event.isError()) {
        startChatState.add(StartChatState.error(
          event.error,
          chatStartResponse: event.data,
        ));
      } else {
        startChatState.add(event);
      }
    });
  }

  @override
  void dispose() {
    startChatState.close();

    super.dispose();
  }
}