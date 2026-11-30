/// File Name :mobile_number_visibility_request.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for MobileNumberVisibility Request

class MobileNumberVisibilityRequest {
  bool? mobileVisibility;

  MobileNumberVisibilityRequest({this.mobileVisibility});

  MobileNumberVisibilityRequest.fromJson(Map<String, dynamic> json) {
    mobileVisibility = json['mobile_visibility'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mobile_visibility'] = this.mobileVisibility;
    return data;
  }
}