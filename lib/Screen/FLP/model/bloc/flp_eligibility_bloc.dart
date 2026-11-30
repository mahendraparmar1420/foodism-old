/// File Name :flp_eligibility)bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 07-Nov-2022
/// Purpose : Flp Eligibility Bloc

import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/flp_eligibility_ds.dart';
import '../state/flp_eligibility_state.dart';



class FlpEligibilityBloc extends BaseBloc {
  final _flpEligibilityDs = FLPEligibilityDs();

  final flpEligibilityState = PublishSubject<FLPEligibilityState>();

  void getUserBalanceDS() {
    final result = _flpEligibilityDs.flpEligibilityDs()
        .map((data) => FLPEligibilityState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FLPEligibilityState.error(error);
    }).startWith(FLPEligibilityState.loading());

    result.listen((event) {
      if (event.isError()) {
        flpEligibilityState.add(FLPEligibilityState.error(event.error, flpEligibilityResponse: event.flpEligibilityResponse));
      } else {
        flpEligibilityState.add(event);
      }
    });
  }

  @override
  void dispose() {
    flpEligibilityState.close();
    super.dispose();
  }
}
