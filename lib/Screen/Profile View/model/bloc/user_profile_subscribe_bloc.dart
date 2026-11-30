/// File Name :event_list_Bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 10-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Profile%20View/model/ds/user_profile_ds.dart';
import 'package:foodism/Screen/Profile%20View/model/ds/user_profile_follow_ds.dart';
import 'package:foodism/Screen/Profile%20View/model/ds/user_profile_subscribe_ds.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../state/user_profile_subscribe_state.dart';

class USerSubscribeProfileBloc extends BaseBloc {
  final _profileDs = ProfileSubscribeDs();

  final profileState = PublishSubject<UserProfileSubscribeState>();

  void profileSubscribeDs({required String url}) {
    final result = _profileDs
        .profileSubscribeDs(url: url)
        .map((data) => UserProfileSubscribeState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserProfileSubscribeState.error(error);
    }).startWith(UserProfileSubscribeState.loading());
    result.listen((event) {
      if (event.isError()) {
        profileState.add(UserProfileSubscribeState.error(
          event.error,
          profileSubscribeResponse:  event.data,
        ));
      } else {
        profileState.add(event);
      }
    });
  }

  @override
  void dispose() {
    profileState.close();

    super.dispose();
  }
}
