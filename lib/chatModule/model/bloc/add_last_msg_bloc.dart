/// File Name : add_last_msg_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 2-Nov-2022
/// Purpose : Add Last Msg

import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../ds/add_last_msg_ds.dart';
import '../state/add_last_msg_state.dart';

class AddLastMsgBloc extends BaseBloc {
  final _addLastMsgDS = AddLastMsgDs();

  final addLastMsgState = PublishSubject<AddLastMsgState>();

  void addLastMsgDs({String? recId,String? msg, String? chatId,String? msgType}) {
    final result = _addLastMsgDS
        .addLastMsgDS(recId: recId,chatMsg: msg,chatId: chatId,msgType: msgType)
        .map((data) => AddLastMsgState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return AddLastMsgState.error(error);
    }).startWith(AddLastMsgState.loading());
    result.listen((event) {
      if (event.isError()) {
        addLastMsgState.add(AddLastMsgState.error(
          event.error,
          addLastMsgResponse:event.data,
        ));
      } else {
        addLastMsgState.add(event);
      }
    });
  }

  @override
  void dispose() {
    addLastMsgState.close();

    super.dispose();
  }
}