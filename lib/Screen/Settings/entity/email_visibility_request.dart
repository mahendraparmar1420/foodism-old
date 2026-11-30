/// File Name :email_visibility_request.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for Email Visibility Request

class EmailVisibilityRequest {
  bool? emailVisibility;

  EmailVisibilityRequest({this.emailVisibility});

  EmailVisibilityRequest.fromJson(Map<String, dynamic> json) {
    emailVisibility = json['email_visibility'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email_visibility'] = this.emailVisibility;
    return data;
  }
}
