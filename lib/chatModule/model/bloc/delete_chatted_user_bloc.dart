/// File Name : delete_chatted_user_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 9-Nov-2022
/// Purpose : Delete Chatted User

import 'package:rxdart/rxdart.dart';
import '../../../base/base_bloc.dart';
import '../ds/delete_chatted_user_ds.dart';
import '../state/delete_chatted_user_state.dart';

class DeleteChattedUserBloc extends BaseBloc {
  final _chattedUserListDS = DeleteChattedUserDs();

  final deleteUserState = PublishSubject<DeleteChattedUserState>();

  void deleteChattedUserDs({String? chatId}) {
    final result = _chattedUserListDS
        .chattedUserDeleteDs(chatId: chatId)
        .map((data) => DeleteChattedUserState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return DeleteChattedUserState.error(error);
    }).startWith(DeleteChattedUserState.loading());
    result.listen((event) {
      if (event.isError()) {
        deleteUserState.add(DeleteChattedUserState.error(
          event.error,
          chattedUserDeleteResponse:event.data,
        ));
      } else {
        deleteUserState.add(event);
      }
    });
  }

  @override
  void dispose() {
    deleteUserState.close();

    super.dispose();
  }
}