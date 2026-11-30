/// File Name :login_phone_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 01-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Login/model/entity/login_phone_request.dart';
import 'package:foodism/Screen/Login/model/state/resend_otp_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/login_phone_ds.dart';
import '../ds/resend_otp_ds.dart';
import '../state/login_bloc_state.dart';


class ReSendOTPBloc extends BaseBloc {
  final _resendDS = ResendOTPDS();

  final resendState = PublishSubject<ReSendOTPBlocState>();

  void resendOTPDS({required LoginPhoneRequest loginPhoneRequest}) {
    final result = _resendDS
        .resendOTPDS(loginPhoneRequest: loginPhoneRequest)
        .map((data) => ReSendOTPBlocState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ReSendOTPBlocState.error(error);
    }).startWith(ReSendOTPBlocState.loading());
    result.listen((event) {
      if (event.isError()) {
        resendState.add(ReSendOTPBlocState.error(
          event.error,
          loginPhoneResponse:  event.data,
        ));
      } else {
        resendState.add(event);
      }
    });
  }

  @override
  void dispose() {
    resendState.close();

    super.dispose();
  }
}
