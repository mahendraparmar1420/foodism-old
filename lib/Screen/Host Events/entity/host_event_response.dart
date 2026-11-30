/// File Name : host_event_response.dart
/// Created by: Aatman Shah
/// Created Date : 9-SEPT-2022
/// Purpose : Host Event response

class HostEventResponse {
  bool? success;
  HostEventData? data;
  List<Errors>? errors;

  HostEventResponse({this.success, this.data,this.errors});

  HostEventResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new HostEventData.fromJson(json['data']) : null;
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(new Errors.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    } if (this.errors != null) {
      data['errors'] = this.errors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HostEventData {
  String? eventType;
  String? name;
  String? description;
  String? startDate;
  String? endDate;
  String? offlineEventAddress;
  String? onlineEventLink;
  String? aboutHost;
  String? termsCondition;
  String? eventLanguage;
  String? cityId;
  int? userId;
  int? createdBy;
  int? status;
  String? slug;
  String? createdAt;
  String? updatedAt;
  int? id;

  HostEventData(
      {this.eventType,
        this.name,
        this.description,
        this.startDate,
        this.endDate,
        this.offlineEventAddress,
        this.onlineEventLink,
        this.aboutHost,
        this.termsCondition,
        this.eventLanguage,
        this.cityId,
        this.userId,
        this.createdBy,
        this.status,
        this.slug,
        this.createdAt,
        this.updatedAt,
        this.id});

  HostEventData.fromJson(Map<String, dynamic> json) {
    eventType = json['event_type'];
    name = json['name'];
    description = json['description'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    offlineEventAddress = json['offline_event_address'];
    onlineEventLink = json['online_event_link'];
    aboutHost = json['about_host'];
    termsCondition = json['terms_condition'];
    eventLanguage = json['event_language'];
    cityId = json['city_id'];
    userId = json['user_id'];
    createdBy = json['created_by'];
    status = json['status'];
    slug = json['slug'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['event_type'] = this.eventType;
    data['name'] = this.name;
    data['description'] = this.description;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['offline_event_address'] = this.offlineEventAddress;
    data['online_event_link'] = this.onlineEventLink;
    data['about_host'] = this.aboutHost;
    data['terms_condition'] = this.termsCondition;
    data['event_language'] = this.eventLanguage;
    data['city_id'] = this.cityId;
    data['user_id'] = this.userId;
    data['created_by'] = this.createdBy;
    data['status'] = this.status;
    data['slug'] = this.slug;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['id'] = this.id;
    return data;
  }
}
class Errors {
  String? rule;
  String? field;
  String? message;

  Errors({this.rule, this.field, this.message});

  Errors.fromJson(Map<String, dynamic> json) {
    rule = json['rule'];
    field = json['field'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rule'] = this.rule;
    data['field'] = this.field;
    data['message'] = this.message;
    return data;
  }
}