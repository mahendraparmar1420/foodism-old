class NotificationListRequest {
  String? page;
  String? limit;

  NotificationListRequest(
      {
        this.page,
        this.limit,
      });

  NotificationListRequest.fromJson(Map<String, dynamic> json) {
    page = json["page"];
    limit = json["limit"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["page"] = page;
    data["limit"] = limit;
    return data;
  }
}
