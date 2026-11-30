class ProfileSubscribeResponse {
  bool? success;
  List<ProfileSubscribeList>? data;

  ProfileSubscribeResponse({this.success, this.data});

  ProfileSubscribeResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <ProfileSubscribeList>[];
      json['data'].forEach((v) {
        data!.add(new ProfileSubscribeList.fromJson(v));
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

class ProfileSubscribeList {
  int? id;
  String? name;
  String? userimage;


  ProfileSubscribeList({this.id, this.name,this.userimage});

  ProfileSubscribeList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    userimage=json['userimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['userimage'] = this.userimage;
    return data;
  }
}
