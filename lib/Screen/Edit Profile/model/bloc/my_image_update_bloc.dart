/// File Name :My_image_update_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-September-2022
/// Purpose : My Image Update BLoc

import 'package:foodism/Screen/Edit%20Profile/model/ds/editprofile_ds.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_request.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_update_request.dart';
import 'package:foodism/Screen/Edit%20Profile/model/state/my_image_update_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';
import '../ds/my_image_update_ds.dart';
import '../state/editprofile_state.dart';

class MyImageUpdateBloc extends BaseBloc {
  final _editProfileImageDS = EditProfileImageDs();

  final editProfileImageState = PublishSubject<MyImageUpdateState>();

  void editProfileDs({required MyImageUpdateRequest myImageUpdateRequest}) {
    final result = _editProfileImageDS
        .editProfileImageDs(myImageUpdateRequest: myImageUpdateRequest)
        .map((data) => MyImageUpdateState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return MyImageUpdateState.error(error);
    }).startWith(MyImageUpdateState.loading());
    result.listen((event) {
      if (event.isError()) {
        editProfileImageState.add(MyImageUpdateState.error(
          event.error,
          myImageUpdateResponse: event.data,
        ));
      } else {
        editProfileImageState.add(event);
      }
    });
  }

  @override
  void dispose() {
    editProfileImageState.close();

    super.dispose();
  }
}
