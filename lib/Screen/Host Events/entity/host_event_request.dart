import 'package:dio/dio.dart';

/// File Name : host_event_request.dart
/// Created by: Aatman Shah
/// Created Date : 9-SEPT-2022
/// Purpose : Host Event request

class HostEventRequest {
  String? eventType;
  String? name;
  String? description;
  String? startDate;
  String? endDate;
  String? offlineEventAddress;
  String? onlineEventLink;
  String? aboutHost;
  String? termsCondition;
  List<MultipartFile>? images;
  int? eventLanguage;
  String? cityId;
  int? status;
  String? eventLanguageType;

  HostEventRequest(
      {this.eventType,
        this.name,
        this.description,
        this.startDate,
        this.endDate,
        this.offlineEventAddress,
        this.onlineEventLink,
        this.aboutHost,
        this.termsCondition,
        this.images,
        this.eventLanguage,
        this.cityId,
        this.status,
        this.eventLanguageType,
      });

  HostEventRequest.fromJson(Map<String, dynamic> json) {
    eventType = json['event_type'];
    name = json['name'];
    description = json['description'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    offlineEventAddress = json['offline_event_address'];
    onlineEventLink = json['online_event_link'];
    aboutHost = json['about_host'];
    termsCondition = json['terms_condition'];
    images = json['images[]'];
    eventLanguage = json['event_language'];
    cityId = json['city_id'];
    status = json['status'];
    eventLanguageType = json['event_language_show'];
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
    data['images[]'] = this.images;
    data['city_id'] = this.cityId;
    data['status'] = this.status;
    data['event_language_show'] = this.eventLanguageType;
    return data;
  }
}
