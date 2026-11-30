/// File Name :deleteAccountConfirmResponse.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for deleteAccountConfirmResponse

class DeleteAccountConfirmResponse {
  bool? success;
  String? message;
  List<Errors>? errors;

  DeleteAccountConfirmResponse({this.success, this.message,this.errors});

  DeleteAccountConfirmResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(new Errors.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.errors != null) {
      data['errors'] = this.errors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Errors {

  String? message;

  Errors({this.message});

  Errors.fromJson(Map<String, dynamic> json) {

    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}