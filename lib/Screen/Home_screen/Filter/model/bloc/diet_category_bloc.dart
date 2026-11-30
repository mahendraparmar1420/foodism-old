/// File Name :dish_sort_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Dish Sort bloc
import 'package:foodism/Screen/Home_screen/Filter/model/ds/diet_category_ds.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/state/diet_category_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class DietCategoryBloc extends BaseBloc {
  final _dietCategoryDS = DietCategoryDS();

  final dietState = PublishSubject<DietCategoryState>();

  void dietCategoryDs() {
    final result = _dietCategoryDS
        .dietCategoryDS()
        .map((data) => DietCategoryState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return DietCategoryState.error(error);
    }).startWith(DietCategoryState.loading());
    result.listen((event) {
      if (event.isError()) {
        dietState.add(DietCategoryState.error(
          event.error,
          dietCategoryResponse: event.data,
        ));
      } else {
        dietState.add(event);
      }
    });
  }

  @override
  void dispose() {
    dietState.close();

    super.dispose();
  }
}

