class UnFollowRequest {
  String? followID;

  UnFollowRequest({this.followID});

  UnFollowRequest.fromJson(Map<String, dynamic> json) {
    followID = json['following_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['following_id'] = followID;
    return data;
  }
}