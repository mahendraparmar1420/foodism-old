class UserReportRequest {
  String? userId;
  String? type;
  String? reason;

  UserReportRequest({this.userId, this.type, this.reason});

  UserReportRequest.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    type = json['type'];
    reason = json['reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['type'] = this.type;
    data['reason'] = this.reason;
    return data;
  }
}
