/// File Name :changeMobileVerifyBloc.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for changeMobileVerifyBloc

import 'package:foodism/Screen/Settings/ds/changeMobileVerifyDs.dart';
import 'package:foodism/Screen/Settings/entity/changeMobileVerify_request.dart';
import 'package:foodism/Screen/Settings/state/changeMobileVerifyState.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';

class ChangeMobileVerifyBloc extends BaseBloc {
  final _changeMobileVerifyDs = ChangeMobileVerifyDS();

  final changeMobileVerifyState = PublishSubject<ChangeMobileVerifyState>();

  void changeMobileDs({required ChangeMobileVerifyRequest changeMobileVerifyRequest}) {
    final result = _changeMobileVerifyDs
        .changeMobileVerifyDS(changeMobileVerifyRequest: changeMobileVerifyRequest)
        .map((data) => ChangeMobileVerifyState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ChangeMobileVerifyState.error(error);
    }).startWith(ChangeMobileVerifyState.loading());
    result.listen((event) {
      if (event.isError()) {
        changeMobileVerifyState.add(ChangeMobileVerifyState.error(
          event.error,
          changeMobileVerifyResponse: event.data,
        ));
      } else {
        changeMobileVerifyState.add(event);
      }
    });
  }

  @override
  void dispose() {
    changeMobileVerifyState.close();

    super.dispose();
  }
}