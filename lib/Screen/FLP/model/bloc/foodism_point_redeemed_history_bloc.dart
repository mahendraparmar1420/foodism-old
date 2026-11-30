/// File Name : foodism_point_redeemed_history_list_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 9-JAN-2022
/// Purpose : foodism point redeemed history list

import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../ds/foodism_point_redeemed_history_ds.dart';
import '../state/foodism_point_redeemed_history_state.dart';

class FoodismPointRedeemedHistoryListBloc extends BaseBloc {
  final _redeemPointHistoryListDs = FoodismPointRedeemedHistoryListDS();

  final redeemPointHistoryState = PublishSubject<RedeemPointHistoryListState>();

  void redeemPointHistoryDS() {
    final result = _redeemPointHistoryListDs.FoodismPointRedeemHistoryListDS()
        .map((data) => RedeemPointHistoryListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RedeemPointHistoryListState.error(error);
    }).startWith(RedeemPointHistoryListState.loading());

    result.listen((event) {
      if (event.isError()) {
        redeemPointHistoryState.add(RedeemPointHistoryListState.error(event.error, historyResponse:event.historyResponse));
      } else {
        redeemPointHistoryState.add(event);
      }
    });
  }

  @override
  void dispose() {
    redeemPointHistoryState.close();
    super.dispose();
  }
}
