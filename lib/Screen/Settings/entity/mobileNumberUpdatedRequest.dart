/// File Name :mobileNumberUpdatedRequest.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for Mobile Number updated Successfully request

class MobileNumberUpdatedRequest {
  String? newPhoneNumber;
  String? otp;
  String? countryCode;

  MobileNumberUpdatedRequest({this.newPhoneNumber, this.otp,this.countryCode});

  MobileNumberUpdatedRequest.fromJson(Map<String, dynamic> json) {
    newPhoneNumber = json['new_phone_number'];
    otp = json['otp'];
    countryCode = json['country_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['new_phone_number'] = this.newPhoneNumber;
    data['otp'] = this.otp;
    data['country_code'] = this.countryCode;
    return data;
  }
}