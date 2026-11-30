import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'dart:io';

import '../../Constraint/color_constraint.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../main.dart';
import '../select_image.dart';
import 'databaseHelper.dart';

/// Represents Homepage for Navigation
class PdfPreviewPage extends StatefulWidget {
  final File url;
  final String senderId;
  final String recId;
  final String fileType;
  final String senderName;
  final String recName;
  final String roomId;
  const PdfPreviewPage({super.key,required this.url,required this.fileType,required this.recId,required this.senderId,required this.recName,required this.roomId,required this.senderName});

  @override
  _PdfPreviewPage createState() => _PdfPreviewPage();
}

class _PdfPreviewPage extends State<PdfPreviewPage> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  dynamic pdfUrl;

  @override
  void initState() {
    print("pdf view is ${widget.url}");
    var a = widget.url.toString().split("File: '").last;
    pdfUrl = a.split("'").first;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
              "PDF Preview",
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
              return false;
            },
            child:
            Center(
              child:  SfPdfViewer.file(
               widget.url,
                key: _pdfViewerKey,
              ),

            )
        ),
      );
  }
}

