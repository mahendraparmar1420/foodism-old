/// File Name :bookmark_add_event_response.dart
/// Created by: Aatman shah
/// Created Date : 16-SEPT-2022
/// Purpose :for Bookmark add event response

class BookmarkAddEventResponse {
  bool? success;
  BookmarkAddEventData? data;
  List<Errors>? errors;
  bool? fail;

  BookmarkAddEventResponse({this.success, this.data,this.errors,this.fail});

  BookmarkAddEventResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new BookmarkAddEventData.fromJson(json['data']) : null;
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(new Errors.fromJson(v));
      });
    }
    fail = json['fail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (this.errors != null) {
      data['errors'] = this.errors!.map((v) => v.toJson()).toList();
    }
    data['fail'] = this.fail;
    return data;
  }
}

class BookmarkAddEventData {
  String? eventId;
  int? userId;
  String? createdAt;
  String? updatedAt;
  int? id;

  BookmarkAddEventData({this.eventId, this.userId, this.createdAt, this.updatedAt, this.id});

  BookmarkAddEventData.fromJson(Map<String, dynamic> json) {
    eventId = json['event_id'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['event_id'] = this.eventId;
    data['user_id'] = this.userId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['id'] = this.id;
    return data;
  }
}

class Errors {

  String? message;

  Errors({this.message});

  Errors.fromJson(Map<String, dynamic> json) {

    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}