class ChattedListResponse {
  bool? success;
  List<chattedListData>? data;

  ChattedListResponse({this.success, this.data});

  ChattedListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <chattedListData>[];
      json['data'].forEach((v) {
        data!.add(new chattedListData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class chattedListData {
  int? id;
  int? receiverId;
  int? userId;
  int? chatId;
  String? chatMsg;
  String? chatType;
  String? createdAt;
  String? updatedAt;
  String? rName;
  String? rHandler;
  String? receiverUserImage;
  String? senderUserImage;
  String? sName;
  String? sHandler;

  chattedListData(
      {this.id,
        this.receiverId,
        this.userId,
        this.chatId,
        this.chatMsg,
        this.chatType,
        this.createdAt,
        this.updatedAt,
        this.rName,
        this.rHandler,
        this.senderUserImage,
        this.receiverUserImage,
        this.sName,
        this.sHandler});

  chattedListData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    receiverId = json['receiver_id'];
    userId = json['user_id'];
    chatId = json['chat_id'];
    chatMsg = json['chat_msg'];
    chatType = json['chat_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    rName = json['r_name'];
    rHandler = json['r_handler'];
    senderUserImage = json['s_userimage'];
    receiverUserImage = json['r_userimage'];
    sName = json['s_name'];
    sHandler = json['s_handler'];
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
    data['r_name'] = rName;
    data['r_handler'] = rHandler;
    data['s_userimage'] = senderUserImage;
    data['r_userimage'] = receiverUserImage;
    data['s_name'] = sName;
    data['s_handler'] = sHandler;
    return data;
  }
}
