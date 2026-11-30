import '../../../Screen/Settings/entity/deleteAccountConfirmRequest.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';
import '../ds/deleteAccountConfirmDs.dart';
import '../state/deleteAccountConfirmState.dart';

/// File Name :deleteAccountConfirmBloc.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for deleteAccountConfirmBloc

class DeleteAccountConfirmBloc extends BaseBloc {
  final _deleteAccountConfirmDs = DeleteAccountConfirmDs();

  final deleteAccountConfirmState = PublishSubject<DeleteAccountConfirmState>();

  void deleteAccountConfirmDs(/*{required DeleteAccountConfirmRequest deleteAccountConfirmRequest}*/) {
    final result = _deleteAccountConfirmDs
        .deleteAccountConfirmDs(/*deleteAccountConfirmRequest: deleteAccountConfirmRequest*/)
        .map((data) => DeleteAccountConfirmState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return DeleteAccountConfirmState.error(error);
    }).startWith(DeleteAccountConfirmState.loading());
    result.listen((event) {
      if (event.isError()) {
        deleteAccountConfirmState.add(DeleteAccountConfirmState.error(
          event.error,
          deleteAccountConfirmResponse: event.data,
        ));
      } else {
        deleteAccountConfirmState.add(event);
      }
    });
  }

  @override
  void dispose() {
    deleteAccountConfirmState.close();

    super.dispose();
  }
}