/// File Name : serving_type_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 21-September-2022
/// Purpose : Serving Type Phone

import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';
import '../ds/serving_type_ds.dart';
import '../state/serving_type_state.dart';

class ServingTypeBloc extends BaseBloc {
  final _servingTypeDs = ServingTypeDS();

  final servingTypeState = PublishSubject<ServingTypeState>();

  void servingTypeDs() {
    final result = _servingTypeDs
        .recipeBookMarkAddDS()
        .map((data) => ServingTypeState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ServingTypeState.error(error);
    }).startWith(ServingTypeState.loading());
    result.listen((event) {
      if (event.isError()) {
        servingTypeState.add(ServingTypeState.error(
          event.error,
          servingTypeResponse: event.data,
        ));
      } else {
        servingTypeState.add(event);
      }
    });
  }

  @override
  void dispose() {
    servingTypeState.close();

    super.dispose();
  }
}
