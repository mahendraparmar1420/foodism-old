import 'package:foodism/Screen/Blocked%20Account/ds/blocked_account_ds.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';
import '../state/blocked_account_state.dart';

class BlockedAccountBloc extends BaseBloc {
  final _blockAccountDs = BlockedAccountDs();

  final blockAccountState = PublishSubject<BlockedAccountState>();

  void blockAccount() {
    final result = _blockAccountDs.BlockDs()
        .map((data) => BlockedAccountState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return BlockedAccountState.error(error);
    }).startWith(BlockedAccountState.loading());

    result.listen((event) {
      if (event.isError()) {
        blockAccountState.add(BlockedAccountState.error(
            event.error, blockedAccountResponse: event.blockedAccountResponse));
      } else {
        blockAccountState.add(event);
      }
    });
  }
}