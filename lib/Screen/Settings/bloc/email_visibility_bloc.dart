/// File Name :email_visibility_bloc.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for email_visibility_bloc

import 'package:foodism/Screen/Settings/ds/email_visibility_ds.dart';
import 'package:foodism/Screen/Settings/entity/email_visibility_request.dart';
import 'package:foodism/Screen/Settings/state/email_visibility_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';

class EmailVisibilityBloc extends BaseBloc {
  final _emailVisibilityDs = EmailVisibilityDs();

  final emailVisibilityState = PublishSubject<EmailVisibilityState>();

  void emailVisibilityDs({required EmailVisibilityRequest emailVisibilityRequest}) {
    final result = _emailVisibilityDs
        .emailVisibilityDs(emailVisibilityRequest: emailVisibilityRequest)
        .map((data) => EmailVisibilityState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return EmailVisibilityState.error(error);
    }).startWith(EmailVisibilityState.loading());
    result.listen((event) {
      if (event.isError()) {
        emailVisibilityState.add(EmailVisibilityState.error(
          event.error,
          emailVisibilityResponse: event.data,
        ));
      } else {
        emailVisibilityState.add(event);
      }
    });
  }

  @override
  void dispose() {
    emailVisibilityState.close();
    super.dispose();
  }
}