/// File Name :diet_category_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Diet Category bloc
import 'package:foodism/Screen/Home_screen/Filter/model/ds/dish_sort_ds.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/state/dish_type_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class DishSortBloc extends BaseBloc {
  final _dishTypeDS = DishSortDs();

  final dishTypeState = PublishSubject<DishTypeState>();

  void dishTypeDS() {
    final result = _dishTypeDS
        .dishTypeDs()
        .map((data) => DishTypeState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return DishTypeState.error(error);
    }).startWith(DishTypeState.loading());
    result.listen((event) {
      if (event.isError()) {
        dishTypeState.add(DishTypeState.error(
          event.error,
          dishTypeResponse: event.data,
        ));
      } else {
        dishTypeState.add(event);
      }
    });
  }

  @override
  void dispose() {
    dishTypeState.close();

    super.dispose();
  }
}