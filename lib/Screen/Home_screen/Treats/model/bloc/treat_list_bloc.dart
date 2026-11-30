/// File Name : treat_list_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 21-Nov-2022
/// Purpose : treat list bloc
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/vlog_list_ds.dart';
import '../entity/treat_list_request.dart';
import '../state/treat_list_state.dart';

class TreatListBloc extends BaseBloc {
  final _treatListDS = TreatListDs();

  final treatState = PublishSubject<treatListState>();

  void treatListDs({required TreatListRequest treatListRequest}) {
    final result = _treatListDS
        .treatListDs(treatListRequest: treatListRequest)
        .map((data) => treatListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return treatListState.error(error);
    }).startWith(treatListState.loading());
    result.listen((event) {
      if (event.isError()) {
        treatState.add(treatListState.error(
          event.error,
          treatListResponse: event.data,
        ));
      } else {
        treatState.add(event);
      }
    });
  }

  @override
  void dispose() {
    treatState.close();

    super.dispose();
  }
}
