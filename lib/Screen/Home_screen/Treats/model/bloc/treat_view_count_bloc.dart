/// File Name :treat_view_count_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-JAN-2023
/// Purpose : Treat Add View Count Bloc
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/treat_view_count_ds.dart';
import '../entity/treat_view_count_request.dart';
import '../state/treat_view_count_state.dart';

class TreatViewCountBloc extends BaseBloc {
  final _treatAddCountDS = TreatAddCountAddDS();

  final treatAddCountState = PublishSubject<TreatAddCountState>();

  void treatViewCountDS({required TreatAddCountRequest treatAddCountRequest}) {
    final result = _treatAddCountDS
        .treatViewCountAddDS(treatAddCountRequest: treatAddCountRequest)
        .map((data) => TreatAddCountState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return TreatAddCountState.error(error);
    }).startWith(TreatAddCountState.loading());
    result.listen((event) {
      if (event.isError()) {
        treatAddCountState.add(TreatAddCountState.error(
          event.error,
          treatViewCountResponse: event.data,
        ));
      } else {
        treatAddCountState.add(event);
      }
    });
  }

  @override
  void dispose() {
    treatAddCountState.close();

    super.dispose();
  }
}
