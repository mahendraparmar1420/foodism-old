class TreatViewCountResponse {
  bool? success;
  int? count;

  TreatViewCountResponse({this.success, this.count});

  TreatViewCountResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['count'] = count;
    return data;
  }
}
