/// File Name :event_list_Bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 10-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Profile%20View/model/ds/user_profile_follow_ds.dart';
import 'package:foodism/Screen/Profile%20View/model/state/user_profile_follow_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class USerFollowProfileBloc extends BaseBloc {
  final _profileDs = ProfileFollowDs();

  final profileState = PublishSubject<UserProfileFollowState>();

  void profileFollowDs({required String url}) {
    final result = _profileDs
        .profileFollowDs(url: url)
        .map((data) => UserProfileFollowState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserProfileFollowState.error(error);
    }).startWith(UserProfileFollowState.loading());
    result.listen((event) {
      if (event.isError()) {
        profileState.add(UserProfileFollowState.error(
          event.error,
          profileFollowResponse: event.data,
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
