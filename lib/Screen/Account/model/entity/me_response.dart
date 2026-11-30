/// File Name : me_response.dart
/// Created by: Aatman Shah
/// Created Date : 1-SEPT-2022
/// Purpose : for user profile response


class MeResponse {
  bool? success;
  MeData? data;
  List<Errors>? errors;

  MeResponse({this.success, this.data, this.errors});

  MeResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? MeData.fromJson(json['data']) : null;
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
    if (errors != null) {
      data['errors'] = errors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Errors {
  String? message;

  Errors({this.message});

  Errors.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    return data;
  }
}

class MeData {
  int? id;
  String? name;
  String? email;
  String? countryCode;
  String? phNumber;
  int? accountState;
  String? handler;
  String? about;
  String? gender;
  String? dateOfBirth;
  int? cityId;
  int? emailState;
  int? mobileVisibility;
  int? emailVisibility;
  String? socialType;
  String? sId;
  String? sToken;
  String? lastLogin;
  String? referralCode;
  String? createdAt;
  String? updatedAt;
  City? city;
  List<Chatid>? chatid;
  Language? language;
  FoodPreference? foodPreference;
  List<CuisinePreference>? cuisinePreference;
  List<MeImages>? images;
  List<Follower>? follower;
  List<Following>? following;

  MeData(
      {this.id,
      this.name,
      this.email,
        this.countryCode,
      this.phNumber,
      this.accountState,
      this.handler,
      this.about,
      this.gender,
      this.dateOfBirth,
      this.cityId,
      this.emailState,
      this.mobileVisibility,
      this.emailVisibility,
      this.socialType,
      this.sId,
      this.chatid,
      this.sToken,
      this.lastLogin,
        this.referralCode,
      this.createdAt,
      this.updatedAt,
      this.city,
      this.language,
      this.foodPreference,
      this.cuisinePreference,
      this.images,
        this.follower,
        this.following});

  MeData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    countryCode = json['country_code'];
    phNumber = json['ph_number'];
    accountState = json['account_state'];
    handler = json['handler'];
    about = json['about'];
    gender = json['gender'];
    dateOfBirth = json['date_of_birth'];
    cityId = json['city_id'];
    emailState = json['email_state'];
    mobileVisibility = json['mobile_visibility'];
    emailVisibility = json['email_visibility'];
    socialType = json['social_type'];
    sId = json['s_id'];
    sToken = json['s_token'];
    lastLogin = json['last_login'];
    referralCode = json['referral_code'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    city = json['city'] != null ? City.fromJson(json['city']) : null;
    if (json['chatid'] != null) {
      chatid = <Chatid>[];
      json['chatid'].forEach((v) {
        chatid!.add(Chatid.fromJson(v));
      });
    }
    language = json['language'] != null
        ? Language.fromJson(json['language'])
        : null;
    foodPreference = json['foodPreference'] != null
        ? FoodPreference.fromJson(json['foodPreference'])
        : null;
    if (json['cuisinePreference'] != null) {
      cuisinePreference = <CuisinePreference>[];
      json['cuisinePreference'].forEach((v) {
        cuisinePreference!.add(CuisinePreference.fromJson(v));
      });
    }
    if (json['images'] != null) {
      images = <MeImages>[];
      json['images'].forEach((v) {
        images!.add(MeImages.fromJson(v));
      });
    }
    if (json['Follower'] != null) {
      follower = <Follower>[];
      json['Follower'].forEach((v) {
        follower!.add(Follower.fromJson(v));
      });
    }
    if (json['Following'] != null) {
      following = <Following>[];
      json['Following'].forEach((v) {
        following!.add(Following.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['country_code'] = countryCode;
    data['ph_number'] = phNumber;
    data['account_state'] = accountState;
    data['handler'] = handler;
    data['about'] = about;
    data['gender'] = gender;
    data['date_of_birth'] = dateOfBirth;
    data['city_id'] = cityId;
    data['email_state'] = emailState;
    data['mobile_visibility'] = mobileVisibility;
    data['email_visibility'] = emailVisibility;
    data['social_type'] = socialType;
    data['s_id'] = sId;
    data['s_token'] = sToken;
    data['last_login'] = lastLogin;
    data['referral_code'] = referralCode;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (chatid != null) {
      data['chatid'] = chatid!.map((v) => v.toJson()).toList();
    }
    if (city != null) {
      data['city'] = city!.toJson();
    }
    if (language != null) {
      data['language'] = language!.toJson();
    }
    if (foodPreference != null) {
      data['foodPreference'] = foodPreference!.toJson();
    }
    if (cuisinePreference != null) {
      data['cuisinePreference'] =
          cuisinePreference!.map((v) => v.toJson()).toList();
    }
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    if (follower != null) {
      data['Follower'] = follower!.map((v) => v.toJson()).toList();
    }
    if (following != null) {
      data['Following'] = following!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Chatid {
  int? id;
  int? receiverId;
  int? userId;
  int? chatId;
  String? chatMsg;
  String? chatType;
  String? createdAt;
  String? updatedAt;
  String? rUserimage;
  String? rName;
  String? rHandler;
  String? sUserimage;
  String? sName;
  String? sHandler;

  Chatid(
      {this.id,
        this.receiverId,
        this.userId,
        this.chatId,
        this.chatMsg,
        this.chatType,
        this.createdAt,
        this.updatedAt,
        this.rUserimage,
        this.rName,
        this.rHandler,
        this.sUserimage,
        this.sName,
        this.sHandler});

  Chatid.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    receiverId = json['receiver_id'];
    userId = json['user_id'];
    chatId = json['chat_id'];
    chatMsg = json['chat_msg'];
    chatType = json['chat_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    rUserimage = json['r_userimage'];
    rName = json['r_name'];
    rHandler = json['r_handler'];
    sUserimage = json['s_userimage'];
    sName = json['s_name'];
    sHandler = json['s_handler'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['receiver_id'] = receiverId;
    data['user_id'] = userId;
    data['chat_id'] = chatId;
    data['chat_msg'] = chatMsg;
    data['chat_type'] = chatType;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['r_userimage'] = rUserimage;
    data['r_name'] = rName;
    data['r_handler'] = rHandler;
    data['s_userimage'] = sUserimage;
    data['s_name'] = sName;
    data['s_handler'] = sHandler;
    return data;
  }
}

class City {
  int? id;
  String? name;
  String? state;

  City({this.id, this.name, this.state});

  City.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    state = json['state'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['state'] = state;
    return data;
  }
}

class Language {
  int? id;
  String? name;
  String? isoCode;

  Language({this.id, this.name, this.isoCode});

  Language.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    isoCode = json['iso_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['iso_code'] = isoCode;
    return data;
  }
}

class FoodPreference {
  int? id;
  String? name;
  int? status;

  FoodPreference({this.id, this.name, this.status});

  FoodPreference.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['status'] = status;
    return data;
  }
}

class CuisinePreference {
  int? id;
  String? name;
  int? status;

  CuisinePreference({this.id, this.name, this.status});

  CuisinePreference.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['status'] = status;
    return data;
  }
}

class MeImages {
  int? id;
  String? imagePath;
  String? useCase;
  String? createdAt;
  int? frontUsersId;

  MeImages(
      {this.id,
      this.imagePath,
      this.useCase,
      this.createdAt,
      this.frontUsersId});

  MeImages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imagePath = json['image_path'];
    useCase = json['use_case'];
    createdAt = json['created_at'];
    frontUsersId = json['front_users_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['image_path'] = imagePath;
    data['use_case'] = useCase;
    data['created_at'] = createdAt;
    data['front_users_id'] = frontUsersId;
    return data;
  }
}
class Follower {
  int? id;
  int? followerId;
  int? followingId;

  Follower({this.id, this.followerId, this.followingId});

  Follower.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    followerId = json['follower_id'];
    followingId = json['following_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['follower_id'] = followerId;
    data['following_id'] = followingId;
    return data;
  }
}
class Following {
  int? id;
  int? followerId;
  int? followingId;

  Following({this.id, this.followerId, this.followingId});

  Following.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    followerId = json['follower_id'];
    followingId = json['following_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['follower_id'] = followerId;
    data['following_id'] = followingId;
    return data;
  }
}
