/// File Name :language_response.dart
/// Created by: Aatman Shah
/// Created Date : 07-September-2022
/// Purpose : Language Response

class LanguageResponse {
  bool? success;
  List<LanguageData>? data;

  LanguageResponse({this.success, this.data});

  LanguageResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <LanguageData>[];
      json['data'].forEach((v) {
        data!.add(LanguageData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LanguageData {
  int? id;
  String? name;
  String? langBgImage;
  String? isoCode;

  LanguageData({this.id, this.name, this.isoCode});

  LanguageData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    langBgImage = json['lang_bg_image'];
    isoCode = json['iso_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['lang_bg_image'] = langBgImage;
    data['iso_code'] = isoCode;
    return data;
  }
}
