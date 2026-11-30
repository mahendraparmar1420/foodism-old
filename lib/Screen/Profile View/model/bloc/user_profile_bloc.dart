/// File Name :event_list_Bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 10-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Profile%20View/model/ds/user_profile_ds.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../state/user_profile_state.dart';

class USerProfileBloc extends BaseBloc {
  final _profileDs = ProfileDs();

  final profileState = PublishSubject<UserProfileState>();

  void profileDs({required String url}) {
    final result = _profileDs
        .profileDs(url: url)
        .map((data) => UserProfileState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserProfileState.error(error);
    }).startWith(UserProfileState.loading());
    result.listen((event) {
      if (event.isError()) {
        profileState.add(UserProfileState.error(
          event.error,
          meResponse: event.data,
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
