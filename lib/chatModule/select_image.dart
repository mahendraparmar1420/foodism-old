import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/chatModule/DatabaseHelper/preview.dart';
import '../Constraint/color_constraint.dart';
import '../Constraint/shared_preferences_constraint.dart';
import '../Utils/app_utils.dart';
import '../Utils/bottomsheet_header.dart';
import '../main.dart';
import 'DatabaseHelper/databaseHelper.dart';
import 'DatabaseHelper/image_preview.dart';
import 'DatabaseHelper/pdf_preview.dart';
import 'DatabaseHelper/video_preview.dart';
import 'chatUtils.dart';

enum SourceType {
  camera,
  gallery,
}

void sendImage(BuildContext sendContext,
    {receiverId,
      receiverName,
      receiverImage,
      senderName,
      chatId,
      senderId,
      isGroup,
      chatBackgroundImage,
      receiverNumber,
      blockBy}) {
  MediaQueryData _info = MediaQuery.of(sendContext);
  showModalBottomSheet(
      context: sendContext,
      backgroundColor: Colors.transparent,
      isScrollControlled: false,
      builder: (context) {
        return Container(
          color: Colors.transparent,
          height: _info.size.height * 0.4 / 1.2,
          width: _info.size.width,
          child: SelectImage(
            buildContext: sendContext,
            receiverId: receiverId,
            receiverName: receiverName,
            receiverImage: receiverImage,
            senderId: senderId,
            senderName: senderName,
            chatId: chatId,
            isGroup: isGroup,
          ),
        );
      });
}

class SelectImage extends StatelessWidget {
  final String? receiverId;
  final String? senderName;
  final String? receiverName;
  final String? chatId;
  final String? receiverImage;
  final bool? isGroup;
  final String? senderId;
  final String? chatBackgroundImage;
  final String? receiverNumber;
  final String? blockBy;
  final BuildContext buildContext;

  const SelectImage(
      {Key? key,
        this.senderId,
        this.receiverId,
        this.receiverName,
        this.receiverImage,
        this.chatId,
        this.senderName,
        this.isGroup,
        this.chatBackgroundImage,
        this.blockBy,
        required this.buildContext,
        this.receiverNumber})
      : super(key: key);

  Widget _iconText(
      String _textValue,
      IconData _iconData,
      double _heightValue,
      double _widthValue,
      ) {
    return Row(
      children: [
        SizedBox(
          width: _widthValue * 0.005,
        ),
        Container(
          height: _heightValue * 0.5,
          width: _widthValue * 0.16,
          decoration:  BoxDecoration(
            color: AppColors.lightRed,

            shape: BoxShape.circle,
          ),
          child: Icon(
            _iconData,
            size: _widthValue * 0.15 * 0.58,
            color: AppColors.appRedColor,
          ),
        ),
        SizedBox(width: _widthValue * 0.06),
        Text(
          _textValue,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: _widthValue * 0.05,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return LayoutBuilder(builder: (context, constraint) {
      return Container(
       // height: size.height * 0.,
        decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: const BorderRadius.only(
                topRight: Radius.circular(15),
                topLeft: Radius.circular(15))),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BottomSheetHeader(
                text: StringConstraint.chooseFrom,

                size: size,
                onTap: () {
                  Navigator.pop(context);
                },
                showFilterIcon: false,
              ),
              Container(
                height: size.height,
                width: size.width,
                color: Colors.white,
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: size.width * 0.04,vertical: size.height * 0.005),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: size.height * 0.01,
                      ),

                      InkWell(
                        onTap: () async {
                          AppUtils.instance.popScreen(context);
                          await _sendMessage('gallery',buildContext, chatId!,);
                        },



                        child: Container(
                          child:   _iconText(
                              StringConstraint.gallery,
                              Icons.photo_outlined,
                              constraint.maxHeight * 0.4,
                              constraint.maxWidth),
                        ),
                      ),
                      SizedBox(
                        height: size.height * 0.01,
                      ),

                      InkWell(
                        onTap: () async {

                          AppUtils.instance.popScreen(context);
                          await  _sendMessage('camera',buildContext,chatId!,);
                        },

                          child: Container(
                          child:   _iconText(
                          StringConstraint.camera,
                              Icons.camera_alt_outlined,
                          constraint.maxHeight * 0.4,
                          constraint.maxWidth),
              ),


                      ),

                      SizedBox(
                        height: size.height * 0.01,
                      ),


                      InkWell(
                        onTap: () async {
                          AppUtils.instance.popScreen(context);
                          await  _sendMessage('doc',buildContext, chatId!);

                        },
                        child: Container(
                          child:   _iconText(
                              StringConstraint.file,
                              Icons.file_open,
                              constraint.maxHeight * 0.4,
                              constraint.maxWidth),
                        ),
                      ),



                      SizedBox(
                        height: size.height * 0.01,
                      ),

                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      );
    });
  }

  _sendMessage(type,context,String roomId) async {
    File filePath;

      if (type == 'doc') {
        print("if");
        filePath = await ChatUtils.selectFile(context, "");
        var fileType = await ChatUtils.checkFileExtension(filePath.path);
        if (filePath != null && fileType != "") {
          print("file type is ${fileType}");
          if (fileType != "doc") {
            AppUtils.instance.pushScreen(context,
                AllPreviewPage(
                  fileType: fileType,
                  recId: receiverId.toString(),
                  recName: receiverName.toString(),
                  roomId: roomId,
                  senderId: senderId.toString(),
                  senderName: senderName.toString(),
                  url: filePath,

                ));
          }
         //
         //  else if(fileType == "pdf"){
         //    AppUtils.instance.pushScreen(context,
         //        PdfPreviewPage(
         //          fileType: fileType,
         //          recId: receiverId.toString(),
         //          recName: receiverName.toString(),
         //          roomId: roomId,
         //          senderId: senderId.toString(),
         //          senderName: senderName.toString(),
         //          url: filePath,
         //        ));
         //  }
         //
         //  else if(fileType == "image"){
         //    AppUtils.instance.pushScreen(context,
         //        ImagePreviewPage(
         //          fileType: fileType,
         //          recId: receiverId.toString(),
         //          recName: receiverName.toString(),
         //          roomId: roomId,
         //          senderId: senderId.toString(),
         //          senderName: senderName.toString(),
         //          url: filePath,
         //        ));
         //  }
         //
          else {
            var imageURL = await DatabaseHelper.uploadFile(
                file: filePath,
                path: "messages",
                userId: SharedPref.localStorage.getString(
                    SharedPrefConstraint.userID).toString());
            debugPrint(imageURL);
            if (imageURL != null) {
              ///Save Image Message
              await DatabaseHelper.ApiCall(
                  senderId: senderId.toString(),
                  recId: receiverId.toString(),
                  text: imageURL.toString(),
                  messageType: fileType ?? "text",
                  SenderName: senderName.toString(),
                  ReceiverName: receiverName.toString(),
                  roomId: roomId);
            }
          }
        }
        else
          {
            showMessage(StringConstraint.fileNotSelected);

           // Navigator.pop(context);
            print("doc else");
          }
      }

    else {
      print("else");
      filePath = await ChatUtils.selectImage(
          sourceType: "$type", isCrop: false, context: context,);
      var fileType = await ChatUtils.checkFileExtension(filePath.path);
      if (filePath != null && fileType != "") {
        ///Save Image in CloudStorage
        AppUtils.instance.pushScreen(context,
            AllPreviewPage(
              fileType: fileType,
              recId: receiverId.toString(),
              recName: receiverName.toString(),
              roomId: roomId,
              senderId: senderId.toString(),
              senderName: senderName.toString(),
              url: filePath,

            ));

        // var imageURL = await DatabaseHelper.uploadFile(
        //     file: filePath,
        //     path: "messages",
        //     userId: SharedPref.localStorage.getString(
        //         SharedPrefConstraint.userID).toString());
        // debugPrint(imageURL);
        // if (imageURL != null) {
        //   ///Save Image Message
        //   await DatabaseHelper.ApiCall(
        //       senderId: senderId.toString(),
        //       recId: receiverId.toString(),
        //       text: imageURL.toString(),
        //       messageType: fileType ?? "text",
        //       SenderName: senderName.toString(),
        //       ReceiverName: receiverName.toString(),
        //       roomId: roomId);
        // }
      }
      else
        {
          showMessage(StringConstraint.fileNotSelected);

        //  Navigator.pop(context);
        }
    }
  }
}

void showMessage(String messageText) {
  Fluttertoast.showToast(
    msg: messageText.toString(),
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.CENTER,
    timeInSecForIosWeb: 1,
    backgroundColor: AppColors.toastBackground,
    textColor:  AppColors.toastTextColor,

    fontSize: 15,
  );
}
