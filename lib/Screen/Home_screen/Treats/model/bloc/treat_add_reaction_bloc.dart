/// File Name :treat_view_count_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-JAN-2023
/// Purpose : Treat Add View Count Bloc
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/treat_add_reaction_ds.dart';
import '../entity/treat_add_reaction_request.dart';
import '../state/treat_add_reaction_state.dart';

class TreatAddReactionBloc extends BaseBloc {
  final _treatAddReactionDS = TreatAddReactionAddDS();

  final treatAddReactionState = PublishSubject<TreatAddReactionState>();

  void treatAddReactionDS(
      {required TreatReactionRequest treatReactionRequest}) {
    final result = _treatAddReactionDS
        .treatAddReactionDS(treatReactionRequest: treatReactionRequest)
        .map((data) => TreatAddReactionState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return TreatAddReactionState.error(error);
    }).startWith(TreatAddReactionState.loading());
    result.listen((event) {
      if (event.isError()) {
        treatAddReactionState.add(TreatAddReactionState.error(
          event.error,
          treatAddReactionResponse: event.data,
        ));
      } else {
        treatAddReactionState.add(event);
      }
    });
  }

  @override
  void dispose() {
    treatAddReactionState.close();

    super.dispose();
  }
}
