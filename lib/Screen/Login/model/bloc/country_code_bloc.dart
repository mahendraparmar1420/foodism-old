import 'package:foodism/Screen/Login/model/state/country_code_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/coutry_code_ds.dart';

/// File Name :country_code_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-OCT-2022
/// Purpose : country code Bloc

class CountryCodeBloc extends BaseBloc {
  final _countryCodeDs = CountryCodeDS();

  final countryCodeState = PublishSubject<CountryCodeState>();

  void countryCodeDS() {
    final result = _countryCodeDs
        .countryCodeDS()
        .map((data) => CountryCodeState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return CountryCodeState.error(error);
    }).startWith(CountryCodeState.loading());
    result.listen((event) {
      if (event.isError()) {
        countryCodeState.add(CountryCodeState.error(
          event.error,
          countryCodeResponse:  event.data,
        ));
      } else {
        countryCodeState.add(event);
      }
    });
  }

  @override
  void dispose() {
    countryCodeState.close();

    super.dispose();
  }
}
