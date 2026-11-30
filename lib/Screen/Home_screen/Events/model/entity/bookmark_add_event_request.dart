/// File Name :bookmark_add_event_request.dart
/// Created by: Aatman shah
/// Created Date : 16-SEPT-2022
/// Purpose :for Bookmark add event request

class BookmarkAddEventRequest {
  String? eventId;

  BookmarkAddEventRequest({this.eventId});

  BookmarkAddEventRequest.fromJson(Map<String, dynamic> json) {
    eventId = json['event_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['event_id'] = this.eventId;
    return data;
  }
}


class BookmarkRemoveEventRequest {
  String? eventId;

  BookmarkRemoveEventRequest({this.eventId});

  BookmarkRemoveEventRequest.fromJson(Map<String, dynamic> json) {
    eventId = json['event_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['event_id'] = this.eventId;
    return data;
  }
}
