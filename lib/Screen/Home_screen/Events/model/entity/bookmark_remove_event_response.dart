/// File Name :bookmark_remove_event_response.dart
/// Created by: Aatman shah
/// Created Date : 16-SEPT-2022
/// Purpose :for Bookmark remove event response

class BookmarkRemoveEventResponse {
  bool? success;
  String? message;
  List<Errors>? errors;
  bool? fail;

  BookmarkRemoveEventResponse({this.success, this.message,this.errors,this.fail});

  BookmarkRemoveEventResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.errors != null) {
      data['errors'] = this.errors!.map((v) => v.toJson()).toList();
    }
    data['fail'] = this.fail;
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