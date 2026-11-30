/// File Name :support_bloc.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for support bloc

import 'package:foodism/Screen/Support/ds/support_ds.dart';
import 'package:foodism/Screen/Support/entity/support_request.dart';
import 'package:foodism/Screen/Support/state/support_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';

class SupportBloc extends BaseBloc {
  final _supportDs = SupportDs();

  final supportState = PublishSubject<SupportState>();

  void supportDs({required SupportRequest supportRequest}) {
    final result = _supportDs
        .supportDs(supportRequest: supportRequest)
        .map((data) => SupportState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return SupportState.error(error);
    }).startWith(SupportState.loading());
    result.listen((event) {
      if (event.isError()) {
        supportState.add(SupportState.error(
          event.error,
          supportResponse: event.data,
        ));
      } else {
        supportState.add(event);
      }
    });
  }

  @override
  void dispose() {
    supportState.close();
    super.dispose();
  }
}