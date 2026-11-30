/// File Name :changeNumberVerify_request.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for mobile verify request

class ChangeMobileVerifyRequest {
  String? newPhoneNumber;
  String? countryCode;

  ChangeMobileVerifyRequest({this.newPhoneNumber,this.countryCode});

  ChangeMobileVerifyRequest.fromJson(Map<String, dynamic> json) {
    newPhoneNumber = json['new_phone_number'];
    countryCode = json['country_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['new_phone_number'] = newPhoneNumber;
    data['country_code'] = countryCode;
    return data;
  }
}
