import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'dart:io';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Screen/Home_screen/Helper/custom_video_controller.dart';
import '../../main.dart';
import '../select_image.dart';
import 'databaseHelper.dart';

class AllPreviewPage extends StatefulWidget {
  final File url;
  final String senderId;
  final String recId;
  final String fileType;
  final String senderName;
  final String recName;
  final String roomId;
  const AllPreviewPage({
    super.key,
    required this.url,
    required this.fileType,
    required this.recId,
    required this.senderId,
    required this.recName,
    required this.roomId,
    required this.senderName,
  });

  @override
  _AllPreviewPage createState() => _AllPreviewPage();
}

class _AllPreviewPage extends State<AllPreviewPage> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  late final BetterVideoPlayerController controller;
  dynamic fileUrl;

  @override
  void initState() {
    var a = widget.url.toString().split("File: '").last;
    fileUrl = a.split("'").first;
    if (widget.fileType == 'video') {
      initializePlayer();
    }
    super.initState();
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
    var size = MediaQuery.of(context).size;
    return Scaffold(

      backgroundColor: Colors.black,
      body: WillPopScope(
          onWillPop: () async {
            Navigator.pop(context);
            showMessage(StringConstraint.fileNotSelected);
            return true;
          },
          child: Stack(
            children: [
              Center(
                child: Container(
                  color: Colors.black,
                  width: size.width,
                  child: widget.fileType == "video"
                      ? Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: size.height * 0.1),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(0),
                            child: BetterVideoPlayer(
                              controller: controller,
                              configuration:
                                  const BetterVideoPlayerConfiguration(
                                controls: CustomControls(isFullScreen: false),
                                fullScreenControls:
                                    CustomControls(isFullScreen: true),
                              ),
                              dataSource: BetterVideoPlayerDataSource(
                                BetterVideoPlayerDataSourceType.file,
                                fileUrl,
                              ),
                            ),
                          ),
                        )
                      : widget.fileType == "pdf"
                          ? Padding(
                    padding: EdgeInsets.only(
                        bottom: size.height * 0.12,
                        top: size.height * 0.12),
                            child: SfPdfViewer.file(
                              widget.url,
                              key: _pdfViewerKey,
                            ),
                          )
                          : SizedBox(
                              width: size.width, child: Image.file(widget.url)),
                ),
              ),
              Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      color: Colors.black38,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                                left: size.height * 0.03,
                                right: size.height * 0.03,
                                bottom: size.height * 0.02,
                                top: size.height * 0.05),
                            child: InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                  showMessage(StringConstraint.fileNotSelected);
                                },
                                child: Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: size.width * 0.08,
                                )),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      color: Colors.black38,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.03),
                                child: FloatingActionButton(
                                  backgroundColor: AppColors.textFontColor2,
                                  child: const Icon(Icons.send),
                                  onPressed: () async {
                                    Navigator.pop(context);
                                    var imageURL =
                                        await DatabaseHelper.uploadFile(
                                            file: widget.url,
                                            path: "messages",
                                            userId: SharedPref.localStorage
                                                .getString(
                                                    SharedPrefConstraint.userID)
                                                .toString());
                                    debugPrint(imageURL);
                                    if (imageURL != null) {
                                      ///Save Image Message
                                      await DatabaseHelper.ApiCall(
                                          senderId: widget.senderId.toString(),
                                          recId: widget.recId.toString(),
                                          text: imageURL.toString(),
                                          messageType:
                                              widget.fileType ?? "text",
                                          SenderName:
                                              widget.senderName.toString(),
                                          ReceiverName:
                                              widget.recName.toString(),
                                          roomId: widget.roomId.toString());
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),
            ],
          )),
    );
  }
}
