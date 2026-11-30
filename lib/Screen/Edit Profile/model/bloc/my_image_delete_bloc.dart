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
import '../ds/my_image_delete_ds.dart';
import '../ds/my_image_update_ds.dart';
import '../entity/my_image_delete_request.dart';
import '../state/editprofile_state.dart';
import '../state/my_image_delete_state.dart';

class MyImageDeleteBloc extends BaseBloc {
  final _deleteProfileImageDS = DeleteProfileImageDs();

  final deleteProfileImageState = PublishSubject<MyImageDeleteState>();

  void deleteProfileDs({required MyImageDeleteRequest myImageDeleteRequest}) {
    final result = _deleteProfileImageDS
        .deleteProfileImageDs(myImageDeleteRequest: myImageDeleteRequest)
        .map((data) => MyImageDeleteState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return MyImageDeleteState.error(error);
    }).startWith(MyImageDeleteState.loading());
    result.listen((event) {
      if (event.isError()) {
        deleteProfileImageState.add(MyImageDeleteState.error(
          event.error,
          myImageDeleteResponse: event.data,
        ));
      } else {
        deleteProfileImageState.add(event);
      }
    });
  }

  @override
  void dispose() {
    deleteProfileImageState.close();

    super.dispose();
  }
}
