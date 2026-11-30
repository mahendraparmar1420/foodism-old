/// File Name :treat_add_bookmark_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-DEC-2022
/// Purpose : Treat Remove Bloc
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/treat_remove_bookmark_ds.dart';
import '../state/treat_remove_bookmark_state.dart';

class TreatBookMarkRemoveBloc extends BaseBloc {
  final _treatBookmarkDS = TreatRemoveBookMarkDS();

  final treatBookMarkState = PublishSubject<TreatRemoveBookMarkState>();

  void recipeRemoveBookMarkDs({required String url}) {
    final result = _treatBookmarkDS
        .recipeBookMarkAddDS(url: url)
        .map((data) => TreatRemoveBookMarkState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return TreatRemoveBookMarkState.error(error);
    }).startWith(TreatRemoveBookMarkState.loading());
    result.listen((event) {
      if (event.isError()) {
        treatBookMarkState.add(TreatRemoveBookMarkState.error(
          event.error,
          treatRemoveResponse: event.data,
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
