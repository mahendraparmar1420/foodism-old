class FirebaseLoginResponse {
  bool? success;
  Data? data;
  int? userId;
  UserData? userData;
  List<Errors>? errors;

  FirebaseLoginResponse(
      {this.success, this.data, this.userId, this.userData, this.errors});

  FirebaseLoginResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    userId = json['user_id'];
    userData =
        json['user_data'] != null ? UserData.fromJson(json['user_data']) : null;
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
    }
    data['user_id'] = userId;
    if (userData != null) {
      data['user_data'] = userData!.toJson();
    }
    if (errors != null) {
      data['errors'] = errors!.map((v) => v.toJson()).toList();
    }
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['token'] = token;
    data['expires_at'] = expiresAt;
    return data;
  }
}

class UserData {
  int? id;
  String? name;
  String? email;
  String? countryCode;
  String? phNumber;
  int? accountState;
  // Null? handler;
  // Null? about;
  // Null? gender;
  // Null? dateOfBirth;
  // Null? cityId;
  // Null? emailState;
  // int? mobileVisibility;
  // int? emailVisibility;
  // String? socialType;
  // String? sId;
  // String? sToken;
  // String? lastLogin;
  // String? referralCode;
  // Null? referralId;
  // String? createdAt;
  // String? updatedAt;
  // Null? language;
  // Null? foodPreference;
  // List<Null>? images;
  // Null? city;
  // List<Null>? follower;
  // List<Null>? following;
  // List<Null>? banks;
  // List<Null>? cuisinePreference;
  // List<Null>? flpRedemption;
  // List<Null>? flpPoint;

  UserData({
    this.id,
    this.name,
    this.email,
    this.countryCode,
    this.phNumber,
    this.accountState,
    // this.handler,
    // this.about,
    // this.gender,
    // this.dateOfBirth,
    // this.cityId,
    // this.emailState,
    // this.mobileVisibility,
    // this.emailVisibility,
    // this.socialType,
    // this.sId,
    // this.sToken,
    // this.lastLogin,
    // this.referralCode,
    // this.referralId,
    // this.createdAt,
    // this.updatedAt,
    // this.language,
    // this.foodPreference,
    // this.images,
    // this.city,
    // this.follower,
    // this.following,
    // this.banks,
    // this.cuisinePreference,
    // this.flpRedemption,
    // this.flpPoint
  });

  UserData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    countryCode = json['country_code'];
    phNumber = json['ph_number'];
    accountState = json['account_state'];
    // handler = json['handler'];
    // about = json['about'];
    // gender = json['gender'];
    // dateOfBirth = json['date_of_birth'];
    // cityId = json['city_id'];
    // emailState = json['email_state'];
    // mobileVisibility = json['mobile_visibility'];
    // emailVisibility = json['email_visibility'];
    // socialType = json['social_type'];
    // sId = json['s_id'];
    // sToken = json['s_token'];
    // lastLogin = json['last_login'];
    // referralCode = json['referral_code'];
    // referralId = json['referral_id'];
    // createdAt = json['created_at'];
    // updatedAt = json['updated_at'];
    // language = json['language'];
    // foodPreference = json['foodPreference'];
    // if (json['images'] != null) {
    //   images = <Null>[];
    //   json['images'].forEach((v) {
    //     images!.add(new Null.fromJson(v));
    //   });
    // }
    // city = json['city'];
    // if (json['Follower'] != null) {
    //   follower = <Null>[];
    //   json['Follower'].forEach((v) {
    //     follower!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['Following'] != null) {
    //   following = <Null>[];
    //   json['Following'].forEach((v) {
    //     following!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['banks'] != null) {
    //   banks = <Null>[];
    //   json['banks'].forEach((v) {
    //     banks!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['cuisinePreference'] != null) {
    //   cuisinePreference = <Null>[];
    //   json['cuisinePreference'].forEach((v) {
    //     cuisinePreference!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['flpRedemption'] != null) {
    //   flpRedemption = <Null>[];
    //   json['flpRedemption'].forEach((v) {
    //     flpRedemption!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['flpPoint'] != null) {
    //   flpPoint = <Null>[];
    //   json['flpPoint'].forEach((v) {
    //     flpPoint!.add(new Null.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['country_code'] = countryCode;
    data['ph_number'] = phNumber;
    data['account_state'] = accountState;
    // data['handler'] = this.handler;
    // data['about'] = this.about;
    // data['gender'] = this.gender;
    // data['date_of_birth'] = this.dateOfBirth;
    // data['city_id'] = this.cityId;
    // data['email_state'] = this.emailState;
    // data['mobile_visibility'] = this.mobileVisibility;
    // data['email_visibility'] = this.emailVisibility;
    // data['social_type'] = this.socialType;
    // data['s_id'] = this.sId;
    // data['s_token'] = this.sToken;
    // data['last_login'] = this.lastLogin;
    // data['referral_code'] = this.referralCode;
    // data['referral_id'] = this.referralId;
    // data['created_at'] = this.createdAt;
    // data['updated_at'] = this.updatedAt;
    // data['language'] = this.language;
    // data['foodPreference'] = this.foodPreference;
    // if (this.images != null) {
    //   data['images'] = this.images!.map((v) => v.toJson()).toList();
    // }
    // data['city'] = this.city;
    // if (this.follower != null) {
    //   data['Follower'] = this.follower!.map((v) => v.toJson()).toList();
    // }
    // if (this.following != null) {
    //   data['Following'] = this.following!.map((v) => v.toJson()).toList();
    // }
    // if (this.banks != null) {
    //   data['banks'] = this.banks!.map((v) => v.toJson()).toList();
    // }
    // if (this.cuisinePreference != null) {
    //   data['cuisinePreference'] =
    //       this.cuisinePreference!.map((v) => v.toJson()).toList();
    // }
    // if (this.flpRedemption != null) {
    //   data['flpRedemption'] =
    //       this.flpRedemption!.map((v) => v.toJson()).toList();
    // }
    // if (this.flpPoint != null) {
    //   data['flpPoint'] = this.flpPoint!.map((v) => v.toJson()).toList();
    // }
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
