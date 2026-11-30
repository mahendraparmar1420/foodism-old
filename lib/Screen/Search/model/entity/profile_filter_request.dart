/// File Name : profile_filter_request.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 15-SEPT-2022
/// Purpose : Profile Filter Request

class ProfileFilterRequest {
  String? search;
  String? dietPreference;
  String? cuisinePreferences;
  String? mutualFollowing;
  List<int>? cityId;
  String? page;
  String? limit;


  ProfileFilterRequest(
      {
        this.search,
        this.dietPreference,
        this.cuisinePreferences,
        this.mutualFollowing,
        this.cityId,
        this.page,
        this.limit,
      });

  ProfileFilterRequest.fromJson(Map<String, dynamic> json) {
    search = json['q'];
    dietPreference = json['diet_preference'];
    cuisinePreferences = json['cuisine_preferences'];
    mutualFollowing = json['mutual_following'];
    cityId = json['city_id'];
    page = json['page'];
    limit = json['limit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['q'] = this.search;
    data['diet_preference'] = dietPreference;
    data['cuisine_preferences'] = cuisinePreferences;
    data['mutual_following'] = mutualFollowing;
    data['city_id'] = cityId;
    data['page']= page;
    data['limit'] = limit;
    return data;
  }
}
