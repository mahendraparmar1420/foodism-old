import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/bookmark_add_event_response.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/bookmark_add_event_request.dart';

/// File Name :bookmark_add_event_Ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 16-SEPT-2022
/// Purpose : Bookmark Add Event Ds

class BookmarkAddEventDs {
  Stream<BookmarkAddEventResponse> bookmarkAddEventDS(

      {required BookmarkAddEventRequest bookmarkAddEventRequest}) {

    FormData formData = FormData.fromMap(bookmarkAddEventRequest.toJson());
    print(":::::::::::::::::::::::::::::${getUserToken()}");
    return RestClient()
        .dio()
        .post(
      RestConstants.bookmarkAddEvent,
      data: formData,
      options: Options(headers:{
        "Content-Type": "multipart/formdata",
        "X-Authorization":
        RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"}),
    )
        .asStream()
        .map(
          (response) {
        return BookmarkAddEventResponse.fromJson(response.data);
      },
    );
  }
}