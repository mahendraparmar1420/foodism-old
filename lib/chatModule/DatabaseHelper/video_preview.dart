import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:foodism/Utils/app_utils.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Screen/Home_screen/Helper/custom_video_controller.dart';
import 'dart:io';
import '../../main.dart';
import '../select_image.dart';
import 'databaseHelper.dart';


class VideoPreview extends StatefulWidget {
  final File url;
  final String senderId;
  final String recId;
  final String fileType;
  final String senderName;
  final String recName;
  final String roomId;
  const VideoPreview({Key? key, required this.url,required this.fileType,required this.recId,required this.senderId,required this.recName,required this.roomId,required this.senderName}) : super(key: key);

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  late ChewieController _chewieController;
  Future? _initializeVideoPlayerFuture;
  late final BetterVideoPlayerController controller;
  dynamic videoUrl;
  @override
  void initState() {
    var a = widget.url.toString().split("File: '").last;
     videoUrl = a.split("'").first;
    super.initState();
      initializePlayer();

  }

  @override
  void dispose() {
    controller.pause();
    controller.dispose();
    controller.removeListener(() {});
    super.dispose();
  }

  initializePlayer() async {
    controller = BetterVideoPlayerController();
  }
  @override
  Widget build(BuildContext context) {
    //  ProgressDialog pd = ProgressDialog(context: context);
    var size = MediaQuery.of(context).size;
    return

      Scaffold(
          appBar: AppBar( titleSpacing: 0.0,
            elevation: 2,
            centerTitle: true,
            leading: InkWell(
                onTap: () {
                 Navigator.pop(context);
                  showMessage(StringConstraint.fileNotSelected);
                },
                child: Icon(
                  Icons.close,
                  color: Colors.black,
                  size: size.width * 0.07,
                )),
            title: Text(
              "Video Preview",
              style: TextStyle(fontFamily: AppFont.latoSemiBold,color: Colors.black),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: InkWell(
                  onTap: () async {
                    Navigator.pop(context);

                    var imageURL = await DatabaseHelper.uploadFile(
                        file: widget.url,
                        path: "messages",
                        userId: SharedPref.localStorage.getString(
                            SharedPrefConstraint.userID).toString());
                    debugPrint(imageURL);
                    if (imageURL != null) {
                      ///Save Image Message
                      await DatabaseHelper.ApiCall(
                          senderId: widget.senderId.toString(),
                          recId: widget.recId.toString(),
                          text: imageURL.toString(),
                          messageType: widget.fileType ?? "text",
                          SenderName: widget.senderName.toString(),
                          ReceiverName: widget.recName.toString(),
                          roomId: widget.roomId.toString());



                    }

                  },
                    child: const Icon(Icons.check,color: Colors.black,)),
              )
            ],
            backgroundColor: AppColors.lightGrey),
          body:   WillPopScope(
              onWillPop: () async {
                // showMessage(StringConstraint.fileNotSelected);
                //
                // AppUtils.instance.popScreen(context);

                return false;
              },
              child:
          Center(
            child:  ClipRRect(
              borderRadius: BorderRadius.circular(0),
              child: BetterVideoPlayer(
                controller: controller,
                configuration: const BetterVideoPlayerConfiguration(
                  allowedScreenSleep: false,
                  controls: CustomControls(isFullScreen: false),
                  fullScreenControls:
                  CustomControls(isFullScreen: true),
                ),
                dataSource: BetterVideoPlayerDataSource(
                  BetterVideoPlayerDataSourceType.file,
                    videoUrl,
                    //"/data/user/0/food.foodism.xyz/cache/file_picker/video_20230114_181531.mp4",

                  // "${StringConstraint.s3ImageURL}/${widget.recipeList.recipeStep!.isEmpty ? "" : "${widget.recipeList.recipeStep![0].file![0] == "/" ? widget.recipeList.recipeStep![0].file!.substring(1,widget.recipeList.recipeStep![0].file!.length)  : widget.recipeList.recipeStep![0].file! }"}"),
                ),
              ),
            ),
          )
      ),
    );
  }
}