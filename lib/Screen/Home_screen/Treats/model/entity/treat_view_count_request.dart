class TreatAddCountRequest {
  String? treatId;
  String? userId;
  String? userIp;

  TreatAddCountRequest({this.treatId, this.userId, this.userIp});

  TreatAddCountRequest.fromJson(Map<String, dynamic> json) {
    treatId = json['treat_id'];
    userId = json['user_id'];
    userIp = json['ip_address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['treat_id'] = treatId;
    data['user_id'] = userId;
    data['ip_address'] = userIp;
    return data;
  }
}
