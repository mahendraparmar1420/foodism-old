/// File Name : host_event_bloc.dart
/// Created by: Aatman Shah
/// Created Date : 9-SEPT-2022
/// Purpose : Host Event bloc

import 'package:foodism/Screen/Host%20Events/ds/host_event_ds.dart';
import 'package:foodism/Screen/Host%20Events/state/host_event_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';
import '../entity/host_event_request.dart';

class HostEventBloc extends BaseBloc {
  final _hostEventDS = HostEventDS();

  final hostEventState = PublishSubject<HostEventState>();

  void hostEventDs({required HostEventRequest hostEventRequest}) {
    final result = _hostEventDS
        .hostEventDS(hostEventRequest: hostEventRequest)
        .map((data) => HostEventState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return HostEventState.error(error);
    }).startWith(HostEventState.loading());
    result.listen((event) {
      if (event.isError()) {
        hostEventState.add(HostEventState.error(
          event.error,
          hostEventResponse: event.data,
        ));
      } else {
        hostEventState.add(event);
      }
    });
  }

  @override
  void dispose() {
    hostEventState.close();

    super.dispose();
  }
}