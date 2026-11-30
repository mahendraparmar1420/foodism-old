/// File Name :signup_request.dart
/// Created by: Aatman shah
/// Created Date : 06-SEPT-2022
/// Purpose :for signup request

class SignupRequest {
  String? name;
  String? phoneNumber;
  // String? password;
  // String? task;
  String? email;
  // bool? accept;
  String? countryCode;
  String? referCode;
  // String? f_name;
  // String? l_name;
  String? deviceName;
  String? deviceToken;

  SignupRequest(
      {this.name,
      this.phoneNumber,
      // this.accept,
      this.email,
      // this.password,
      // this.task,
      this.countryCode,
      this.referCode,
      this.deviceName,
      this.deviceToken});

  SignupRequest.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    phoneNumber = json['phone_number'];
    // password=json['password'];
    // task=json['task'];
    email = json['email'];
    // accept=json['accept'];
    countryCode = json['country_code'];
    referCode = json['referral_code'];
    deviceName = json['device_name'];
    deviceToken = json['device_token'];
    // f_name = json['f_name'];
    // l_name = json['l_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['phone_number'] = phoneNumber;
    // data['password']=this.password;
    // data['task']=this.task;
    data['email'] = email;
    // data["accept"]=this.accept;
    data['country_code'] = countryCode;
    data['referral_code'] = referCode;
    data['device_name'] = deviceName;
    data['device_token'] = deviceToken;
    // data['f_name'] = this.f_name;
    // data['l_name'] = this.l_name;
    return data;
  }
}
