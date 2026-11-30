class FollowRequest {
  String? followID;

  FollowRequest({this.followID});

  FollowRequest.fromJson(Map<String, dynamic> json) {
    followID = json['following_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['following_id'] = followID;
    return data;
  }
}