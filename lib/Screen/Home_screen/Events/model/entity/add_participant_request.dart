class AddParticipantRequest {
  String? communicationPreference;
  String? email;
  String? eventId;
  String? fullName;
  String? phone;

  AddParticipantRequest(
      {this.communicationPreference,
        this.email,
        this.eventId,
        this.fullName,
        this.phone});

  AddParticipantRequest.fromJson(Map<String, dynamic> json) {
    communicationPreference = json['communication_preference'];
    email = json['email'];
    eventId = json['event_id'];
    fullName = json['full_name'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['communication_preference'] = communicationPreference;
    data['email'] = email;
    data['event_id'] = eventId;
    data['full_name'] = fullName;
    data['phone'] = phone;
    return data;
  }
}
