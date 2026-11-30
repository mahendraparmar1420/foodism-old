/// File Name :followers_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-SEPT-2022
/// Purpose : Subscribe bloc
import 'package:foodism/Screen/Followers%20Screen/model/ds/followers_ds.dart';
import 'package:foodism/Screen/Followers%20Screen/model/state/followers_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';

class SubscribeBloc extends BaseBloc {
  final _subscribeDs = SubscribeDs();

  final subscribeState = PublishSubject<SubscribeState>();

  void subscribeDs() {
    final result = _subscribeDs
        .subScribeDS()
        .map((data) => SubscribeState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return SubscribeState.error(error);
    }).startWith(SubscribeState.loading());

    result.listen((event) {
      if (event.isError()) {
        subscribeState.add(SubscribeState.error(event.error,
            subscribeResponse: event.subscribeResponse));
      } else {
        subscribeState.add(event);
      }
    });
  }

  @override
  void dispose() {
    subscribeState.close();

    super.dispose();
  }
}
