/// File Name :editprofile_bloc.dart
/// Created by: Aatman Shah
/// Created Date : 03-September-2022
/// Purpose : edit profile bloc

import 'package:foodism/Screen/Edit%20Profile/model/ds/editprofile_ds.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_request.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../state/editprofile_state.dart';

class EditProfileBloc extends BaseBloc {
  final _editProfileDS = EditProfileDs();

  final editProfileState = PublishSubject<EditProfileState>();

  void editProfileDs({required EditProfileRequest editProfileRequest}) {
    final result = _editProfileDS
        .editProfileDs(editProfileRequest: editProfileRequest)
        .map((data) => EditProfileState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return EditProfileState.error(error);
    }).startWith(EditProfileState.loading());
    result.listen((event) {
      if (event.isError()) {
        editProfileState.add(EditProfileState.error(
          event.error,
          editProfileResponse: event.data,
        ));
      } else {
        editProfileState.add(event);
      }
    });
  }

  @override
  void dispose() {
    editProfileState.close();

    super.dispose();
  }
}
