/// File Name :deleteAccountRequestBloc.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for deleteAccountRequestBloc

import 'package:foodism/Screen/Settings/ds/deleteAccountRequestDs.dart';
import 'package:foodism/Screen/Settings/state/deleteAccountRequestState.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_bloc.dart';


class DeleteAccountRequestBloc extends BaseBloc {
  final _deleteAccountDs = DeleteAccountRequestDs();

  final deleteAccountState = PublishSubject<DeleteAccountRequestState>();

  void deleteAccount() {
    final result = _deleteAccountDs.deleteAccountState()
        .map((data) => DeleteAccountRequestState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return DeleteAccountRequestState.error(error);
    }).startWith(DeleteAccountRequestState.loading());

    result.listen((event) {
      if (event.isError()) {
        deleteAccountState.add(DeleteAccountRequestState.error(event.error, deleteAccountResponse: event.deleteAccountResponse));
      } else {
        deleteAccountState.add(event);
      }
    });
  }

  @override
  void dispose() {
    deleteAccountState.close();
    super.dispose();
  }
}