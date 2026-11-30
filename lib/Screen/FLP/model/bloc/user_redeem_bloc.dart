/// File Name : user_redeem_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 28-OCT-2022
/// Purpose : User redeem Bloc
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/user_redeem_ds.dart';
import '../entity/user_redeem_request.dart';
import '../state/user_redeem_state.dart';

class UserRedeemBloc extends BaseBloc {
  final _userReemDs = UserRedeemAddDS();

  final userRedeemState = PublishSubject<UserRedeemState>();

  void userRedeemDS({required UserRedeemRequest userRedeemRequest}) {
    final result = _userReemDs
        .userRedeemDS(userRedeemRequest: userRedeemRequest)
        .map((data) => UserRedeemState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserRedeemState.error(error);
    }).startWith(UserRedeemState.loading());

    result.listen((event) {
      if (event.isError()) {
        userRedeemState.add(UserRedeemState.error(event.error,
            userRedeemResponse: event.userRedeemResponse));
      } else {
        userRedeemState.add(event);
      }
    });
  }

  @override
  void dispose() {
    userRedeemState.close();
    super.dispose();
  }
}
