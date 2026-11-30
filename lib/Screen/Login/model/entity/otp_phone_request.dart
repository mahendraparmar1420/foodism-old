class OTPPhoneRequest {
  String? phone_number;
  String? country_code;
  String? otp;
  String? device_name;
  String? device_token;
  String? task;


  OTPPhoneRequest({this.phone_number,this.otp,this.device_name,this.device_token,this.task,this.country_code});

  OTPPhoneRequest.fromJson(Map<String, dynamic> json) {
    phone_number = json['phone_number'];
    country_code = json['country_code'];
    otp = json["otp"];
    device_name = json["device_name"];
    device_token = json["device_token"];
    task=json["task"];
    country_code = json['country_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['phone_number'] = phone_number;
    data['country_code'] = country_code;
    data["otp"] = otp;
    data["device_name"] = device_name;
    data["device_token"] =device_token;
    data["task"]=task;
    data['country_code'] = country_code;
    return data;
  }
}