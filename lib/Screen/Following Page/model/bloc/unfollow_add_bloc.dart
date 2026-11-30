/// File Name :following_add_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 05 - SEPT - 2022
/// Purpose : Subscribe bloc
import 'package:foodism/Screen/Following%20Page/model/ds/unfollow_ds.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/unfollow_request.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../state/unfollow_state.dart';

class UnFollowBloc extends BaseBloc {
  final _unfollowDs = UnFollowDS();

  final unfollowState = PublishSubject<UnFollowState>();

  void followDs({required UnFollowRequest unFollowRequest}) {
    final result = _unfollowDs
        .unfollowingDS(unFollowRequest: unFollowRequest)
        .map((data) => UnFollowState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UnFollowState.error(error);
    }).startWith(UnFollowState.loading());

    result.listen((event) {
      if (event.isError()) {
        unfollowState.add(UnFollowState.error(event.error,
            unFollowResponse: event.unFollowResponse));
      } else {
        unfollowState.add(event);
      }
    });
  }

  @override
  void dispose() {
    unfollowState.close();

    super.dispose();
  }
}
