
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/redeem_ds.dart';
import '../entity/redeem_request.dart';
import '../state/redeem_state.dart';

class RedeemBloc extends BaseBloc {
  final _redeemDs = RedeemDS();

  final redeemState = PublishSubject<RedeemState>();

  void redeemPointsDS({required RedeemRequest redeemRequest}) {
    final result = _redeemDs.redeemDS(redeemRequest: redeemRequest)
        .map((data) => RedeemState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RedeemState.error(error);
    }).startWith(RedeemState.loading());

    result.listen((event) {
      if (event.isError()) {
        redeemState.add(RedeemState.error(event.error, redeemResponse: event.redeemResponse));
      } else {
        redeemState.add(event);
      }
    });
  }

  @override
  void dispose() {
    redeemState.close();
    super.dispose();
  }
}