class TreatListRequest {
  String? page;
  String? limit;
  String? userId;
  String? search;
  List<String>? treatList;

  TreatListRequest({
    this.page,
    this.limit,
    this.userId,
    this.search,
    this.treatList,
  });

  TreatListRequest.fromJson(Map<String, dynamic> json) {
    page = json["page"];
    limit = json["limit"];
    userId = json['user_id'];
    search = json["q"];
    treatList = json['treat_category[]'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["page"] = page;
    data["limit"] = limit;
    data['user_id'] = userId;
    data["q"] = search;
    data['treat_category[]'] = treatList;
    return data;
  }
}
