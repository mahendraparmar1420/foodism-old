/// File Name : treat_list_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 21-Nov-2022
/// Purpose : treat Single bloc
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/treat_single_ds.dart';
import '../state/treat_single_state.dart';

class TreatSingleBloc extends BaseBloc {
  final _treatSingleDS = TreatSingleDs();
  final treatState = PublishSubject<TreatSingleState>();

  void treatListDs({required String id}) {
    final result = _treatSingleDS
        .treatSingleDs(id: id)
        .map((data) => TreatSingleState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return TreatSingleState.error(error);
    }).startWith(TreatSingleState.loading());
    result.listen((event) {
      if (event.isError()) {
        treatState.add(TreatSingleState.error(
          event.error,
          treatSingleResponse: event.data,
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
