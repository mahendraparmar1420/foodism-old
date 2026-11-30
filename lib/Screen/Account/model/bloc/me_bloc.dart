import 'package:foodism/Screen/Account/model/ds/me_ds.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../state/me_state.dart';

/// File Name :auth_bloc.dart
/// Created by: Aatman shah
/// Created Date : 1-SEPT-2022
/// Purpose : Auth ME bloc

class MeBloc extends BaseBloc {
  final _meDs = MeDs();

  final meState = PublishSubject<MeState>();

  void me() {
    final result = _meDs.ViewProfileDs()
        .map((data) => MeState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return MeState.error(error);
    }).startWith(MeState.loading());

    result.listen((event) {
      if (event.isError()) {
        meState.add(MeState.error(event.error, meResponse: event.meResponse));
      } else {
        meState.add(event);
      }
    });
  }

  @override
  void dispose() {
    meState.close();

    super.dispose();
  }
}
