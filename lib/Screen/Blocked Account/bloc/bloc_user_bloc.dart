import 'package:foodism/Screen/Blocked%20Account/ds/bloc_user_ds.dart';
import 'package:foodism/Screen/Blocked%20Account/entity/block_user_request.dart';
import 'package:foodism/Screen/Blocked%20Account/state/block_user_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';

class BlockUserBloc extends BaseBloc {
  final _blockUserDs = BlockUserDS();

  final blockUserState = PublishSubject<BlockedUserState>();

  void blockUserDs({required BlockUserRequest blockUserRequest}) {
    final result = _blockUserDs.blockUserDs(blockUserRequest: blockUserRequest)
        .map((data) => BlockedUserState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return BlockedUserState.error(error);
    }).startWith(BlockedUserState.loading());

    result.listen((event) {
      if (event.isError()) {
        blockUserState.add(BlockedUserState.error(
            event.error, blockUserResponse:  event.blockUserResponse));
      } else {
        blockUserState.add(event);
      }
    });
  }
}