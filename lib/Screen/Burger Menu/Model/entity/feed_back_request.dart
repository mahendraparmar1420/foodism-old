
class FeedBackRequest {
  String? name;
  String? email;
  String? mobileNumber;
  String? location;
  String? organization;
  String? applicable;
  String? foodIndustry;
  String? collaborateWithUs;
  String? collaborateWithYou;
  String? fUpdates;
  String? anythings;
  String? dob;
  String? fbMedia;
  String? trMedia;
  String? igMedia;
  String? lnMedia;
  String? other;

  FeedBackRequest({
    this.name,
    this.email,
    this.mobileNumber,
    this.location,
    this.organization,
    this.applicable,
    this.foodIndustry,
    this.collaborateWithUs,
    this.collaborateWithYou,
    this.fUpdates,
    this.anythings,
    this.dob,
    this.fbMedia,
    this.trMedia,
    this.lnMedia,
    this.igMedia,
    this.other,
  });

  FeedBackRequest.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    mobileNumber = json['mobile_number'];
    location = json['location'];
    organization = json['organization'];
    applicable = json['applicable'];
    foodIndustry = json['foodIndustry'];
    collaborateWithUs = json['collaborate_with_us'];
    collaborateWithYou = json['collaborate_with_you'];
    fUpdates = json['f_updates'];
    anythings = json['anythings'];
    dob = json['dob'];
    fbMedia = json['fb_media'];
    trMedia = json['tr_media'];
    lnMedia = json['ln_media'];
    igMedia = json['ig_media'];
    other = json['other'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    data['mobile_number'] = this.mobileNumber;
    data['location'] = this.location;
    data['organization'] = this.organization;
    data['applicable'] = this.applicable;
    data['foodIndustry'] = this.foodIndustry;
    data['collaborate_with_us'] = this.collaborateWithUs;
    data['collaborate_with_you'] = this.collaborateWithYou;
    data['f_updates'] = this.fUpdates;
    data['anythings'] = this.anythings;
    data['dob'] = this.dob;
    data['fb_media'] = this.fbMedia;
    data['tr_media'] = this.trMedia;
    data['ln_media'] = this.lnMedia;
    data['ig_media'] = this.igMedia;
    data['other'] = this.other;
    return data;
  }
}
