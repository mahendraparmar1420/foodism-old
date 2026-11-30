class AddLastMsgResponse {
  bool? success;
  AddLastMsgData? data;

  AddLastMsgResponse({this.success, this.data});

  AddLastMsgResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new AddLastMsgData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class AddLastMsgData {
  int? id;
  String? receiverId;
  int? userId;
  String? chatId;
  String? chatMsg;
  String? chatType;
  String? createdAt;
  String? updatedAt;

  AddLastMsgData(
      {this.id,
        this.receiverId,
        this.userId,
        this.chatId,
        this.chatMsg,
        this.chatType,
        this.createdAt,
        this.updatedAt});

  AddLastMsgData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    receiverId = json['receiver_id'];
    userId = json['user_id'];
    chatId = json['chat_id'];
    chatMsg = json['chat_msg'];
    chatType = json['chat_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['receiver_id'] = receiverId;
    data['user_id'] = userId;
    data['chat_id'] = chatId;
    data['chat_msg'] = chatMsg;
    data['chat_type'] = chatType;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
