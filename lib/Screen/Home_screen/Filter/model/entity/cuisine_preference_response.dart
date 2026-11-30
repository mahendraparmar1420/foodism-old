class CuisinesPreferenceResponse {
  bool? success;
  List<CuisinesPreferenceList>? data;

  CuisinesPreferenceResponse({this.success, this.data});

  CuisinesPreferenceResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <CuisinesPreferenceList>[];
      json['data'].forEach((v) {
        data!.add(CuisinesPreferenceList.fromJson(v));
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

class CuisinesPreferenceList {
  int? id;
  String? name;
  String? cusineBgImage;
  int? status;

  CuisinesPreferenceList({this.id, this.name, this.status});

  CuisinesPreferenceList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    cusineBgImage = json['cusine_bg_image'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['cusine_bg_image'] = cusineBgImage;
    data['status'] = status;
    return data;
  }
}
