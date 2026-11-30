class OTPPhoneResponse {
  bool? success;
  Data? data;
  bool? fail;
  String? message;

  OTPPhoneResponse({this.success, this.data,this.fail, this.message});

  OTPPhoneResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    fail = json['fail'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['fail'] = this.fail;
    data['message'] = this.message;
    return data;
  }
}

class Data {
  String? type;
  String? token;
  String? expiresAt;

  Data({this.type, this.token, this.expiresAt});

  Data.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    token = json['token'];
    expiresAt = json['expires_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['token'] = this.token;
    data['expires_at'] = this.expiresAt;
    return data;
  }
}
