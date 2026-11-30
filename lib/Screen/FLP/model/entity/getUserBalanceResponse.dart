class UserBalanceResponse {
  bool? success;
  GetUserBalance? data;

  UserBalanceResponse({this.success, this.data});

  UserBalanceResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? GetUserBalance.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class GetUserBalance {
  dynamic totalFLPPoints;
  dynamic totalAvailableFLPPoints;
  dynamic totalFLPRedemptionPendingPoints;
  dynamic totalFLPCompletedPoints;
  dynamic minWithdrawalPoints;


  GetUserBalance(
      {this.totalFLPPoints,
        this.totalAvailableFLPPoints,
        this.totalFLPRedemptionPendingPoints,
        this.totalFLPCompletedPoints,
        this.minWithdrawalPoints});

  GetUserBalance.fromJson(Map<String, dynamic> json) {
    totalFLPPoints = json['totalFLPPoints'];
    totalAvailableFLPPoints = json['totalAvailableFLPPoints'];
    totalFLPRedemptionPendingPoints = json['totalFLPRedemptionPendingPoints'];
    totalFLPCompletedPoints = json['totalFLPCompletedPoints'];
    minWithdrawalPoints = json['min_withdrawal_points'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalFLPPoints'] = totalFLPPoints;
    data['totalAvailableFLPPoints'] = totalAvailableFLPPoints;
    data['totalFLPRedemptionPendingPoints'] =
        totalFLPRedemptionPendingPoints;
    data['totalFLPCompletedPoints'] = totalFLPCompletedPoints;
    data['min_withdrawal_points'] = minWithdrawalPoints;

    return data;
  }
}
