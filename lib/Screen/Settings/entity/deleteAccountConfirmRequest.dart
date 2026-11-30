/// File Name :deleteAccountConfirmRequest.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for deleteAccountConfirmRequest

class DeleteAccountConfirmRequest {
  String? otp;

  DeleteAccountConfirmRequest({this.otp});

  DeleteAccountConfirmRequest.fromJson(Map<String, dynamic> json) {
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['otp'] = this.otp;
    return data;
  }
}