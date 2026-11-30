/// File Name :following_add_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 05 - SEPT - 2022
/// Purpose : Subscribe bloc
import 'package:foodism/Screen/Following%20Page/model/entity/follow_request.dart';
import 'package:foodism/Screen/Following%20Page/model/state/follow_add_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/follow_add_ds.dart';

class FollowBloc extends BaseBloc {
  final _followDs = FollowDs();

  final followState = PublishSubject<FollowState>();

  void followDs({required FollowRequest followRequest}) {
    final result = _followDs
        .followingDS(followRequest: followRequest)
        .map((data) => FollowState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FollowState.error(error);
    }).startWith(FollowState.loading());

    result.listen((event) {
      if (event.isError()) {
        followState.add(FollowState.error(event.error,
            followResponse: event.followResponse));
      } else {
        followState.add(event);
      }
    });
  }

  @override
  void dispose() {
    followState.close();

    super.dispose();
  }
}
