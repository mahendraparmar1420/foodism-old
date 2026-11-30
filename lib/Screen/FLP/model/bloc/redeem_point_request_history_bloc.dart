/// File Name : redeem_point_request_history_list_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 6-JAN-2022
/// Purpose : redeem point request history list

import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../ds/redeem_point_request_history_ds.dart';
import '../state/redeem_point_request_history_state.dart';

class RedeemPointRequestHistoryListBloc extends BaseBloc {
  final _redeemPointRequestListDs = RedeemPointRequestHistoryListDS();

  final redeemRequestHistoryState = PublishSubject<RedeemPointRequestHistoryListState>();

  void redeemRequestHistoryDS() {
    final result = _redeemPointRequestListDs.userRedeemHistoryListDS()
        .map((data) => RedeemPointRequestHistoryListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RedeemPointRequestHistoryListState.error(error);
    }).startWith(RedeemPointRequestHistoryListState.loading());

    result.listen((event) {
      if (event.isError()) {
        redeemRequestHistoryState.add(RedeemPointRequestHistoryListState.error(event.error, requestListingResponse:event.requestListingResponse));
      } else {
        redeemRequestHistoryState.add(event);
      }
    });
  }

  @override
  void dispose() {
    redeemRequestHistoryState.close();
    super.dispose();
  }
}
