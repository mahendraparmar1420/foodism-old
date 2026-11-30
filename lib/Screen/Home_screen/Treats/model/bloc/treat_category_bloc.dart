/// File Name :treat_category_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 12-JAN-2023
/// Purpose : Treat Category Bloc

import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/treat_category_ds.dart';
import '../state/treat_category_state.dart';


class TreatCategoryBloc extends BaseBloc {
  final _treatCategoryds = TreatCategoryDS();

  final treatCategoryState = PublishSubject<TreatCategoryState>();

  void treatCategoryDs() {
    final result = _treatCategoryds
        .treatCategoryDs()
        .map((data) => TreatCategoryState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return TreatCategoryState.error(error);
    }).startWith(TreatCategoryState.loading());
    result.listen((event) {
      if (event.isError()) {
        treatCategoryState.add(TreatCategoryState.error(
          event.error,
          treatCategoryResponse:  event.data,
        ));
      } else {
        treatCategoryState.add(event);
      }
    });
  }

  @override
  void dispose() {
    treatCategoryState.close();

    super.dispose();
  }
}
