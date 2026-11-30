import 'package:foodism/Screen/City/ds/city_ds.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';
import '../state/city_state.dart';

/// File Name :city_bloc.dart
/// Created by: Aatman shah
/// Created Date : 7-SEPT-2022
/// Purpose : City bloc

class CityBloc extends BaseBloc {
  final _cityDs = CityDs();

  final cityState = PublishSubject<CityState>();

  void city() {
    final result = _cityDs.cityDs()
        .map((data) => CityState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return CityState.error(error);
    }).startWith(CityState.loading());

    result.listen((event) {
      if (event.isError()) {
        cityState.add(CityState.error(event.error, cityResponse: event.cityResponse));
      } else {
        cityState.add(event);
      }
    });
  }

  @override
  void dispose() {
    cityState.close();

    super.dispose();
  }
}