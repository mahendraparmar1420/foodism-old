import 'package:foodism/Screen/Home_screen/Filter/model/ds/language_ds.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/state/language_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

/// File Name :language_bloc.dart
/// Created by: Aatman Shah
/// Created Date : 07-September-2022
/// Purpose : Language bloc

class LanguageBloc extends BaseBloc {
  final _languageDs = LanguageDs();

  final languageState = PublishSubject<LanguageState>();

  void languageCategoryDs() {
    final result = _languageDs
        .languageDS()
        .map((data) => LanguageState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return LanguageState.error(error);
    }).startWith(LanguageState.loading());
    result.listen((event) {
      if (event.isError()) {
        languageState.add(LanguageState.error(
          event.error,
          languageResponse: event.data,
        ));
      } else {
        languageState.add(event);
      }
    });
  }

  @override
  void dispose() {
    languageState.close();

    super.dispose();
  }
}