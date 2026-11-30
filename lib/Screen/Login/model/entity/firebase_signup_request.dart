/// File Name :signup_request.dart
/// Created by: Aatman shah
/// Created Date : 06-SEPT-2022
/// Purpose :for signup request

class FirebaseSignupRequest {
  String? phoneNumber;
  String? email;
  String? countryCode;

  FirebaseSignupRequest({this.phoneNumber,this.email,this.countryCode});

  FirebaseSignupRequest.fromJson(Map<String, dynamic> json) {
    phoneNumber = json['phone_number'];
    email=json['email'];
    countryCode = json['country_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_number'] = this.phoneNumber;
    data['email']=this.email;
    data['country_code'] = this.countryCode;
    return data;
  }
}
