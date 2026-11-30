import 'package:foodism/Screen/Settings/ds/mobile_number_visibility_ds.dart';
import 'package:foodism/Screen/Settings/state/mobile_number_visibility_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';
import '../entity/mobile_number_visibility_request.dart';

/// File Name :mobile_number_visibility_bloc.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for mobile_number_visibility_bloc

class MobileNumberVisibilityBloc extends BaseBloc {
  final _mobileNumberVisibilityDs = MobileNumberVisibilityDs();

  final mobileNumberVisibilityState = PublishSubject<MobileNumberVisibilityState>();

  void mobileVisibilityDs({required MobileNumberVisibilityRequest mobileNumberVisibilityRequest}) {
    final result = _mobileNumberVisibilityDs
        .mobileNumberVisibilityDs(mobileNumberVisibilityRequest: mobileNumberVisibilityRequest)
        .map((data) => MobileNumberVisibilityState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return MobileNumberVisibilityState.error(error);
    }).startWith(MobileNumberVisibilityState.loading());
    result.listen((event) {
      if (event.isError()) {
        mobileNumberVisibilityState.add(MobileNumberVisibilityState.error(
          event.error,
          mobileNumberVisibilityResponse: event.data,
        ));
      } else {
        mobileNumberVisibilityState.add(event);
      }
    });
  }

  @override
  void dispose() {
    mobileNumberVisibilityState.close();

    super.dispose();
  }
}