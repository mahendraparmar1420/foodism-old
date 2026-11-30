class NotificationReadRequest {
  String? readFlag;
  String? updateTime;

  NotificationReadRequest(
      {
        this.readFlag,
        this.updateTime,
      });

  NotificationReadRequest.fromJson(Map<String, dynamic> json) {
    readFlag = json["read_flag"];
    updateTime = json["updated_time"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["read_flag"] = readFlag;
    data["updated_time"] = updateTime;
    return data;
  }
}
