class NotificationReadResponse {
  bool? success;
  NotificationList? data;

  NotificationReadResponse({this.success, this.data});

  NotificationReadResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? NotificationList.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class NotificationList {
  int? id;
  int? userId;
  String? title;
  String? description;
  String? readFlag;
  String? createdAt;
  String? updatedAt;

  NotificationList(
      {this.id,
        this.userId,
        this.title,
        this.description,
        this.readFlag,
        this.createdAt,
        this.updatedAt});

  NotificationList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    title = json['title'];
    description = json['description'];
    readFlag = json['read_flag'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['title'] = title;
    data['description'] = description;
    data['read_flag'] = readFlag;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
