/// File Name :signup_response.dart
/// Created by: Aatman shah
/// Created Date : 06-SEPT-2022
/// Purpose :for signup response

class SignupResponse {
  bool? success;
  Data? data;
  List<Errors>? errors;

  SignupResponse({this.success, this.data,this.errors});

  SignupResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(Errors.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }    if (errors != null) {
      data['errors'] = errors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  User? user;
  Token? token;

  Data({this.user, this.token});

  Data.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'] != null ? Token.fromJson(json['token']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (token != null) {
      data['token'] = token!.toJson();
    }
    return data;
  }
}

class User {
  String? name;
  String? email;
  String? countryCode;
  int? accountState;
  String? phNumber;
  String? referralCode;
  String? createdAt;
  String? updatedAt;
  int? id;

  User(
      {this.name,
        this.email,
        this.countryCode,
        this.accountState,
        this.phNumber,
        this.referralCode,
        this.createdAt,
        this.updatedAt,
        this.id});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    countryCode = json['country_code'];
    accountState = json['account_state'];
    phNumber = json['ph_number'];
    referralCode = json['referral_code'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['country_code'] = countryCode;
    data['account_state'] = accountState;
    data['ph_number'] = phNumber;
    data['referral_code'] = referralCode;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['id'] = id;
    return data;
  }
}

class Token {
  String? type;
  String? token;
  String? expiresAt;

  Token({this.type, this.token, this.expiresAt});

  Token.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    token = json['token'];
    expiresAt = json['expires_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['token'] = token;
    data['expires_at'] = expiresAt;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['rule'] = rule;
    data['field'] = field;
    data['message'] = message;
    return data;
  }
}
