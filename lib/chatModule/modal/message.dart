class MessageModel {
  final String? snapshotId;
  final String? text;
  final String? type;
  final String? senderName;
  final String? receiverName;
  final String? senderId;
  final String? receiverId;
  final String? senderImage;
  final String? receiverImage;
  final String? senderStatus;
  final String? receiverStatus;
  final String? status;
  final String? createdAt;
  bool isMe;
  final DateTime? createdAtDate;
  final String? isReceivedblockcheck;

  MessageModel({
    this.snapshotId,
    this.text,
    this.type,
    this.senderName,
    this.receiverName,
    this.senderId,
    this.receiverId,
    this.senderImage,
    this.receiverImage,
    this.senderStatus,
    this.receiverStatus,
    this.status,
    this.createdAt,
    required this.isMe,
    this.createdAtDate,
    this.isReceivedblockcheck,
  });
}
