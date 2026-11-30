class userListResponse {
  bool? success;
  List<userListData>? data;

  userListResponse({this.success, this.data});

  userListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <userListData>[];
      json['data'].forEach((v) {
        data!.add(new userListData.fromJson(v));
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

class userListData {
  int? id;
  String? name;
  int? cityId;
  int? chatId;
  String? handler;
  List<Newchat>? newchat;
  String? userimage;

  userListData(
      {this.id,
        this.name,
        this.cityId,
        this.chatId,
        this.handler,
        this.newchat,
        this.userimage});

  userListData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    cityId = json['city_id'];
    chatId = json['chat_id'];
    handler = json['handler'];
    if (json['newchat'] != null) {
      newchat = <Newchat>[];
      json['newchat'].forEach((v) {
        newchat!.add(new Newchat.fromJson(v));
      });
    }
    userimage = json['userimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['city_id'] = cityId;
    data['chat_id'] = chatId;
    data['handler'] = handler;
    if (newchat != null) {
      data['newchat'] = newchat!.map((v) => v.toJson()).toList();
    }
    data['userimage'] = userimage;
    return data;
  }
}

class Newchat {
  int? id;
  int? senderId;
  int? receiverId;
  int? chatId;

  Newchat({this.id, this.senderId, this.receiverId, this.chatId});

  Newchat.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    chatId = json['chat_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sender_id'] = senderId;
    data['receiver_id'] = receiverId;
    data['chat_id'] = chatId;
    return data;
  }
}
