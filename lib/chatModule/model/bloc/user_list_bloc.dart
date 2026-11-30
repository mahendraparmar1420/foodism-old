/// File Name : userList_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 27-october-2022
/// Purpose : user list

import 'package:foodism/chatModule/model/ds/user_list_ds.dart';
import 'package:foodism/chatModule/model/state/user_list_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';

class UserListBloc extends BaseBloc {
  final _userListDs = UserListDS();

  final userListState = PublishSubject<UserListState>();

  void userListDs({String? search}) {
    final result = _userListDs
        .userListDs(search:search)
        .map((data) => UserListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserListState.error(error);
    }).startWith(UserListState.loading());
    result.listen((event) {
      if (event.isError()) {
        userListState.add(UserListState.error(
          event.error,
          listResponse:  event.data,
        ));
      } else {
        userListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    userListState.close();

    super.dispose();
  }
}
