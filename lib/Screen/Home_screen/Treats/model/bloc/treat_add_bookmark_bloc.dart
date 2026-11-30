/// File Name :treat_add_bookmark_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-DEC-2022
/// Purpose : Treat Add Bloc
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/treat_add_bookmark_ds.dart';
import '../state/treat_add_bookmark_state.dart';

class TreatBookMarkAddBloc extends BaseBloc {
  final _treatBookmarkDS = TreatAddBookMarkDS();

  final treatBookMarkState = PublishSubject<TreatAddBookMarkState>();

  void recipeAddBookMarkDs({required String url}) {
    final result = _treatBookmarkDS
        .recipeBookMarkAddDS(url: url)
        .map((data) => TreatAddBookMarkState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return TreatAddBookMarkState.error(error);
    }).startWith(TreatAddBookMarkState.loading());
    result.listen((event) {
      if (event.isError()) {
        treatBookMarkState.add(TreatAddBookMarkState.error(
          event.error,
          treatAddResponse: event.data,
        ));
      } else {
        treatBookMarkState.add(event);
      }
    });
  }

  @override
  void dispose() {
    treatBookMarkState.close();

    super.dispose();
  }
}
