class UserRedeemRequest {
  String? flpPoint;
  String? note;


  UserRedeemRequest(
      {this.flpPoint,
        this.note,
       });

  UserRedeemRequest.fromJson(Map<String, dynamic> json) {
    flpPoint = json['flp_points'];
    note = json['notes'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['flp_points'] = this.flpPoint;
    data['notes'] = this.note;

    return data;
  }
}
