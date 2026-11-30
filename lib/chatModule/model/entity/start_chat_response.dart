class ChatStartResponse {
  bool? success;
  startChatDataShow? data;

  ChatStartResponse({this.success, this.data});

  ChatStartResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new startChatDataShow.fromJson(json['data']) : null;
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

class startChatDataShow {
  int? userId;
  String? receiverId;
  String? chatMsg;
  String? chatId;
  String? createdAt;
  String? updatedAt;
  int? id;

  startChatDataShow(
      {this.userId,
        this.receiverId,
        this.chatMsg,
        this.chatId,
        this.createdAt,
        this.updatedAt,
        this.id});

  startChatDataShow.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    receiverId = json['receiver_id'];
    chatMsg = json['chat_msg'];
    chatId = json['chat_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['receiver_id'] = receiverId;
    data['chat_msg'] = chatMsg;
    data['chat_id'] = chatId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['id'] = id;
    return data;
  }
}
