/// File Name :googleSignin_response.dart
/// Created by: Aatman shah
/// Created Date : 14-SEPT-2022
/// Purpose :for Google signup request

class GoogleSignInRequest {
  String? sToken;
  String? email;
  String? sId;
  String? socialType;
  String? name;

  GoogleSignInRequest({this.sToken, this.email, this.sId, this.socialType,this.name});

  GoogleSignInRequest.fromJson(Map<String, dynamic> json) {
    sToken = json['sToken'];
    email = json['email'];
    sId = json['sId'];
    socialType = json['socialType'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sToken'] = sToken;
    data['email'] = email;
    data['sId'] = sId;
    data['socialType'] = socialType;
    data['name'] = name;
    return data;
  }
}
