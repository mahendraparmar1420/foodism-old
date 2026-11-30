import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:foodism/chatModule/model/bloc/add_last_msg_bloc.dart';
import 'package:foodism/chatModule/model/entity/add_last_msg_response.dart';
import '../model/bloc/chat_notification_bloc.dart';
import '../model/entity/chat_notification_response.dart';
import 'encrypt_decrypt.dart';

chatNotificationResponse notificationResponse = chatNotificationResponse();
ChatNotificationBloc chatNotificationBloc = ChatNotificationBloc();
AddLastMsgBloc lastMsgBloc = AddLastMsgBloc();
AddLastMsgResponse addLastMsgResponse = AddLastMsgResponse();

class DatabaseHelper {
  /// Upload file to FireStore
  static uploadFile({
    required File file,
    required String path,
    required String userId,
  }) async {
    try {
      /// Image name
      String imageName =
          userId + DateTime.now().millisecondsSinceEpoch.toString();

      /// Upload file
      final UploadTask uploadTask = FirebaseStorage.instance
          .ref()
          .child(path + '/' + userId + '/' + imageName)
          .putFile(file);
      final TaskSnapshot snapshot = await uploadTask;
      String url = await snapshot.ref.getDownloadURL();

      /// return file link
      return url;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  /// chat notification api
   static ApiCall({
     required String roomId,
     required String text,
     required String messageType,
     required String recId,
     required String SenderName,
     required String ReceiverName,
     required String senderId}) async {
    print("Room is is ${roomId}");
    try {


      FirebaseFirestore.instance.collection('chats').doc(
           roomId
      ).collection('messages').add({
        'type': EncryptionDecryption.encryptMessage(messageType),
        'text': EncryptionDecryption.encryptMessage(text),
        'senderId' : EncryptionDecryption.encryptMessage(senderId),
        'receiverId' : EncryptionDecryption.encryptMessage(recId),
        'sender': EncryptionDecryption.encryptMessage(SenderName),
        'receiver': EncryptionDecryption.encryptMessage(ReceiverName),
        'senderStatus': EncryptionDecryption.encryptMessage('read'), // 'read',
        'receiverStatus': EncryptionDecryption.encryptMessage('read'),
        'Created_at': DateTime.now(),
      });
      try {
        LastMsgApiCall(roomId: roomId,
            text: EncryptionDecryption.encryptMessage(text.toString()),
            recId: recId,
            messageType: messageType);

      } catch (e) {
        debugPrint(e.toString());
      }

      try {
        var lastMessage = '';
        if (messageType == "text") {
          lastMessage = text.toString();
        }
        if (messageType == "image") {
          lastMessage = "📷 Photo";
        }
        if (messageType == "video") {
          lastMessage = "🎥 Video";
        }
        if (messageType == "doc" || messageType == "docx") {
          lastMessage = "📃 Document";
        }
        if (messageType == "pdf") {
          lastMessage = "📄 PDF";
        }
        chatNotificationBloc.chatNotificationDs(
            chatId: roomId, msg: lastMessage, recId:recId,type:'chat');
      } catch (e) {
        debugPrint(e.toString());
      }

    } catch (e) {
      debugPrint(e.toString());
    };
  }

  static LastMsgApiCall({String? roomId,String? text,String? messageType,String? recId}) async {
    try {
      lastMsgBloc.addLastMsgDs(
          chatId: roomId,
          msg: text,
          recId:recId,
          msgType: messageType);
    } catch (e) {
      debugPrint(e.toString());
    }
  }


    static changeMessageStatus(
      {required roomId,
        required fieldName,
        required value,
        required dataId}) async {
    try {
      //ToDo
      await FirebaseFirestore.instance
          .collection("chats")
          .doc(roomId)
          .collection("messages")
          .doc(dataId)
          .update({
        '$fieldName':'${EncryptionDecryption.encryptMessage(value)}'
      }); //
    } catch (e) {
      debugPrint(e.toString());
    }
  }

}



