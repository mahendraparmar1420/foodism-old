class ParticipateListResponse {
  bool? success;
  List<ParticipateData>? data;

  ParticipateListResponse({this.success, this.data});

  ParticipateListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <ParticipateData>[];
      json['data'].forEach((v) {
        data!.add(ParticipateData.fromJson(v));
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

class ParticipateData {
  int? userId;
  String? fullName;
  String? userImage;

  ParticipateData({this.userId, this.fullName});

  ParticipateData.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    fullName = json['name'];
    userImage = json['userimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['name'] = fullName;
    data['userimage'] = userImage;
    return data;
  }
}
