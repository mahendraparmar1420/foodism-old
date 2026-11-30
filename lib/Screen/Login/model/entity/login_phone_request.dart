class LoginPhoneRequest {
  String? phone_number;
  String? country_code;
  String? deviceName;
  String? deviceToken;

  LoginPhoneRequest({this.phone_number,this.country_code, this.deviceName,
    this.deviceToken});

  LoginPhoneRequest.fromJson(Map<String, dynamic> json) {
    phone_number = json['phone_number'];
    country_code = json['country_code'];
    deviceName = json['device_name'];
    deviceToken = json['device_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['phone_number'] = phone_number;
    data['country_code'] = country_code;
    if(deviceToken != "" && deviceToken != null) {
      data['device_name'] = deviceName;
      data['device_token'] = deviceToken;
    }
    return data;
  }
}