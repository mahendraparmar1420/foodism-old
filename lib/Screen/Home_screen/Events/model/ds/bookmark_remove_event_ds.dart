import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/bookmark_add_event_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/bookmark_add_event_response.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/bookmark_remove_event_response.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

/// File Name :bookmark_remove_event_Ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 16-SEPT-2022
/// Purpose : Bookmark remove Event Ds

class BookmarkRemoveDS {
  Stream<BookmarkRemoveEventResponse> bookmarkEventRemoveState({required BookmarkRemoveEventRequest bookmarkRemoveEventRequest}) {
    return RestClient()
        .dio()
        .get(
      RestConstants.bookmarkRemoveEvent,
      queryParameters: bookmarkRemoveEventRequest.toJson(),
      options: Options(headers:{
        "X-Authorization":
        RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        print("Responce is ===>>>>>>>>>>>>>>>>>>>>>>>>${response.statusCode}");
        return BookmarkRemoveEventResponse.fromJson(response.data);
      },
    );
  }
}