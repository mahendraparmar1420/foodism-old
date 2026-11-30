/// File Name :following_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 05 - SEPT - 2022
/// Purpose : Subscribe bloc
import 'package:foodism/Screen/Following%20Page/model/ds/following_ds.dart';
import 'package:foodism/Screen/Following%20Page/model/state/following_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';

class FollowingBloc extends BaseBloc {
  final _followingDs = FollowingDs();

  final followingState = PublishSubject<FollowingState>();

  void followDs() {
    final result = _followingDs
        .followingDS()
        .map((data) => FollowingState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FollowingState.error(error);
    }).startWith(FollowingState.loading());

    result.listen((event) {
      if (event.isError()) {
        followingState.add(FollowingState.error(event.error,
            followingResponse: event.followingResponse));
      } else {
        followingState.add(event);
      }
    });
  }

  @override
  void dispose() {
    followingState.close();

    super.dispose();
  }
}
