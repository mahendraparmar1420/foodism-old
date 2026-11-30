/// File Name :diet_category_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Diet Category bloc
import 'package:foodism/Screen/Home_screen/Filter/model/state/cuisine_preference_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/cuisine_preference_ds.dart';

class CuisinePreferencesBloc extends BaseBloc {
  final _cuisinePreferenceDS = CuisinePreferenceDs();

  final cuisinesState = PublishSubject<CuisinesPreferenceState>();

  void cuisinePreferenceDs() {
    final result = _cuisinePreferenceDS
        .cuisinesPreferenceDS()
        .map((data) => CuisinesPreferenceState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return CuisinesPreferenceState.error(error);
    }).startWith(CuisinesPreferenceState.loading());
    result.listen((event) {
      if (event.isError()) {
        cuisinesState.add(CuisinesPreferenceState.error(
          event.error,
          cuisinesTypeResponse: event.data,
        ));
      } else {
        cuisinesState.add(event);
      }
    });
  }

  @override
  void dispose() {
    cuisinesState.close();

    super.dispose();
  }
}
