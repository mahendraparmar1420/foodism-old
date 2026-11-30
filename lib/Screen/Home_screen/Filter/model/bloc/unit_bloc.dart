/// File Name :diet_category_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Diet Category bloc
import 'package:foodism/Screen/Home_screen/Filter/model/ds/dish_sort_ds.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/ds/unit_ds.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/state/dish_type_state.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/state/unit_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class UnitBloc extends BaseBloc {
  final _unitDs = UnitDs();

  final unitState = PublishSubject<UnitState>();

  void unitDs() {
    final result = _unitDs
        .unitDs()
        .map((data) => UnitState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UnitState.error(error);
    }).startWith(UnitState.loading());
    result.listen((event) {
      if (event.isError()) {
        unitState.add(UnitState.error(
          event.error,
          unitResponse:  event.data,
        ));
      } else {
        unitState.add(event);
      }
    });
  }

  @override
  void dispose() {
    unitState.close();

    super.dispose();
  }
}