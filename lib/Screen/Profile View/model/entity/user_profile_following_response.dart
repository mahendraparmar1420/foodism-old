class ProfileFollowResponse {
  bool? success;
  List<FollowData>? data;

  ProfileFollowResponse({this.success, this.data});

  ProfileFollowResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <FollowData>[];
      json['data'].forEach((v) {
        data!.add(new FollowData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FollowData {
  int? id;
  String? name;
  String? userimage;

  FollowData({this.id, this.name,this.userimage});

  FollowData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    userimage=json["userimage"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['userimage']=this.userimage;
    return data;
  }
}
