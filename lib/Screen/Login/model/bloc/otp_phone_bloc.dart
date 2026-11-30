/// File Name :otp_phone_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 01-September-2022
/// Purpose : OTP With Phone
import 'package:foodism/Screen/Login/model/ds/otp_phone_ds.dart';
import 'package:foodism/Screen/Login/model/entity/otp_phone_request.dart';
import 'package:foodism/Screen/Login/model/state/otp_bloc_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';

class OTPPhoneBloc extends BaseBloc {
  final _otpDS = OTPPhoneDS();

  final otpState = PublishSubject<OTPBlocState>();

  void otpPhoneDS({required OTPPhoneRequest otpPhoneRequest}) {
    final result = _otpDS
        .otpPhoneDS(otpPhoneRequest: otpPhoneRequest)
        .map((data) => OTPBlocState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OTPBlocState.error(error);
    }).startWith(OTPBlocState.loading());
    result.listen((event) {
      if (event.isError()) {
        otpState.add(OTPBlocState.error(
          event.error,
          otpPhoneResponse: event.data,
        ));
      } else {
        otpState.add(event);
      }
    });
  }

  @override
  void dispose() {
    otpState.close();

    super.dispose();
  }
}
