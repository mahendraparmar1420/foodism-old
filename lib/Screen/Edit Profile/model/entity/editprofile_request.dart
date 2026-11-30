/// File Name :editprofile_request.dart
/// Created by: Aatman Shah
/// Created Date : 03-September-2022
/// Purpose : edit profile request

class EditProfileRequest {
  String? name;
  String? handler;
  String? about;
  String? gender;
  String? dateOfBirth;
  String? cityId;
  String? languageId;
  String? foodPreferenceId;
  String? cuisinePreference;
  // String? email;

  EditProfileRequest(
      {this.name,
      this.handler,
      this.about,
      this.gender,
      this.dateOfBirth,
      this.cityId,
      this.languageId,
      this.foodPreferenceId,
      this.cuisinePreference,
      // this.email
      });

  EditProfileRequest.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    handler = json['handler'];
    about = json['about'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    cityId = json['cityId'];
    languageId = json['languageId'];
    foodPreferenceId = json['foodPreferenceId'];
    cuisinePreference = json['cuisinePreference'];
    // email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['handler'] = handler;
    data['about'] = about;
    data['gender'] = gender;
    data['dateOfBirth'] = dateOfBirth;
    data['cityId'] = cityId;
    data['languageId'] = languageId;
    data['foodPreferenceId'] = foodPreferenceId;
    data['cuisinePreference'] = cuisinePreference;
    // data['email'] = this.email;
    return data;
  }
}
