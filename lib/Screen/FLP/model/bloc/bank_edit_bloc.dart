import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/bank_edit_ds.dart';
import '../entity/edit_bank_request.dart';
import '../state/bank_edit_state.dart';

class UserBankEditBloc extends BaseBloc {
  final _bankEditDs = UserBankEditDS();

  final editBankState = PublishSubject<UserBankEditState>();

  void editUserBankListDS(
      {required UserBankEditRequest userBankEditRequest, required int id}) {
    final result = _bankEditDs
        .userBankEditDS(userBankEditRequest: userBankEditRequest, id: id)
        .map((data) => UserBankEditState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserBankEditState.error(error);
    }).startWith(UserBankEditState.loading());

    result.listen((event) {
      if (event.isError()) {
        editBankState.add(UserBankEditState.error(event.error,
            editBankResponse: event.editBankResponse));
      } else {
        editBankState.add(event);
      }
    });
  }

  @override
  void dispose() {
    editBankState.close();
    super.dispose();
  }
}
