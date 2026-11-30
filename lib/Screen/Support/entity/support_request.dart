/// File Name :support_request.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for Support Request

class SupportRequest {
  String? subject;
  String? description;
  String? image;

  SupportRequest({this.subject, this.description, this.image});

  SupportRequest.fromJson(Map<String, dynamic> json) {
    subject = json['subject'];
    description = json['description'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['subject'] = this.subject;
    data['description'] = this.description;
    data['image'] = this.image;
    return data;
  }
}
