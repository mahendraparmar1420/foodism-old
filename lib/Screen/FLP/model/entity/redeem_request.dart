class RedeemRequest {
  int? flpPoints;
  String? notes;

  RedeemRequest({this.flpPoints, this.notes});

  RedeemRequest.fromJson(Map<String, dynamic> json) {
    flpPoints = json['flp_points'];
    notes = json['notes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['flp_points'] = this.flpPoints;
    data['notes'] = this.notes;
    return data;
  }
}
