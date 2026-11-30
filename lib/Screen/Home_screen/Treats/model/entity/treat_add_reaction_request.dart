class TreatReactionRequest {
  String? treatId;
  String? reaction;

  TreatReactionRequest({this.treatId, this.reaction});

  TreatReactionRequest.fromJson(Map<String, dynamic> json) {
    treatId = json['treat_id'];
    reaction = json['reaction'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['treat_id'] = treatId;
    data['reaction'] = reaction;
    return data;
  }
}
