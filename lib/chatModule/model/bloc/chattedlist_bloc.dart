/// File Name : chatted_list_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 18-October-2022
/// Purpose : Chatted User List


import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';
import '../ds/chattedlist_ds.dart';
import '../state/chattedlist_state.dart';


class chattedUserListBloc extends BaseBloc {
  final _chattedUserListDs = ChattedUserListDS();

  final chattedUserListState = PublishSubject<ChattedUserListState>();

  void chattedListDs() {
    final result = _chattedUserListDs
        .chattedListUserDS()
        .map((data) => ChattedUserListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ChattedUserListState.error(error);
    }).startWith(ChattedUserListState.loading());
    result.listen((event) {
      if (event.isError()) {
        chattedUserListState.add(ChattedUserListState.error(
          event.error,
          chattedListResponse: event.data,
        ));
      } else {
        chattedUserListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    chattedUserListState.close();

    super.dispose();
  }
}
