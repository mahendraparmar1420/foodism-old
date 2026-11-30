class MyImageUpdateResponse {
  bool? success;
  MyImageUpdate? data;
  List<Errors>? errors;


  MyImageUpdateResponse({this.success, this.data,this.errors});

  MyImageUpdateResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data =
        json['data'] != null ? MyImageUpdate.fromJson(json['data']) : null;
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

class MyImageUpdate {
  int? id;
  String? name;
  String? email;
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
  String? createdAt;
  String? updatedAt;
  Language? language;
  City? city;
  FoodPreference? foodPreference;
  List<CuisinePreference>? cuisinePreference;
  List<Images>? images;

  MyImageUpdate(
      {this.id,
      this.name,
      this.email,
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
      this.sToken,
      this.lastLogin,
      this.createdAt,
      this.updatedAt,
      this.language,
      this.city,
      this.foodPreference,
      this.cuisinePreference,
      this.images});

  MyImageUpdate.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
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
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    language = json['language'] != null
        ? Language.fromJson(json['language'])
        : null;
    city = json['city'] != null ? City.fromJson(json['city']) : null;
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
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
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
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (language != null) {
      data['language'] = language!.toJson();
    }
    if (city != null) {
      data['city'] = city!.toJson();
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

class Images {
  int? id;
  String? imagePath;
  String? useCase;
  String? createdAt;
  int? frontUsersId;

  Images(
      {this.id,
      this.imagePath,
      this.useCase,
      this.createdAt,
      this.frontUsersId});

  Images.fromJson(Map<String, dynamic> json) {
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