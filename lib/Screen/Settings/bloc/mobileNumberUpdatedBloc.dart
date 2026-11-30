/// File Name :mobileNumberUpdatedBloc.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for mobileNumberUpdatedBloc


import 'package:foodism/Screen/Settings/ds/mobileNumberUpdatedDs.dart';
import 'package:foodism/Screen/Settings/state/mobileNumberUpdatedState.dart';
import 'package:rxdart/rxdart.dart';


import '../../../base/base_bloc.dart';
import '../entity/mobileNumberUpdatedRequest.dart';

class MobileNumberUpdatedBloc extends BaseBloc {
  final _mobileNumberUpdatedDs = MobileNumberUpdatedDs();

  final mobileNumberUpdatedState = PublishSubject<MobileNumberUpdatedState>();

  void mobileUpdatedDs({required MobileNumberUpdatedRequest mobileNumberUpdatedRequest}) {
    final result = _mobileNumberUpdatedDs
        .mobileNumberUpdatedDs(mobileNumberUpdatedRequest: mobileNumberUpdatedRequest)
        .map((data) => MobileNumberUpdatedState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return MobileNumberUpdatedState.error(error);
    }).startWith(MobileNumberUpdatedState.loading());
    result.listen((event) {
      if (event.isError()) {
        mobileNumberUpdatedState.add(MobileNumberUpdatedState.error(
          event.error,
          mobileNumberUpdatedResponse: event.data,
        ));
      } else {
        mobileNumberUpdatedState.add(event);
      }
    });
  }

  @override
  void dispose() {
    mobileNumberUpdatedState.close();

    super.dispose();
  }
}