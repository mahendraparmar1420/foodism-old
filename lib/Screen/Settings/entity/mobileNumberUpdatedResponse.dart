/// File Name :mobileNumberUpdatedResponse.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for Mobile Number updated Successfully response

class MobileNumberUpdatedResponse {
  bool? success;
  String? message;

  MobileNumberUpdatedResponse({this.success, this.message});

  MobileNumberUpdatedResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    return data;
  }
}
