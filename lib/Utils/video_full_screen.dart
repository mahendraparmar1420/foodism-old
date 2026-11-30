
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:video_player/video_player.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/component_constraint.dart';


class LandScapePlayerPage extends StatefulWidget {
  const LandScapePlayerPage({Key? key, required this.controller}) : super(key: key);

  final VideoPlayerController controller;

  @override
  State<LandScapePlayerPage> createState() => _LandScapePlayerPageState();
}

class _LandScapePlayerPageState extends State<LandScapePlayerPage> {

Future _landscapeMode() async{
  await SystemChrome.setPreferredOrientations([
    widget.controller.value.aspectRatio > 1 ? DeviceOrientation.landscapeLeft :
    // DeviceOrientation.landscapeRight,
    DeviceOrientation.portraitUp,
  ]);
}

Future _setAllOrientation() async {
  await SystemChrome.setPreferredOrientations(DeviceOrientation.values);
}


@override
  void initState() {
    _landscapeMode();
    super.initState();
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp]);
    _setAllOrientation();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
Size size = MediaQuery.of(context).size;
    return WillPopScope(
    onWillPop: () async {
      SystemChrome.setPreferredOrientations(
          [DeviceOrientation.portraitUp]);
      return true;
    }  ,    child: Scaffold(
        appBar: AppBarShow.appBarShow(color: Colors.white),
        // appBar: AppBar(title: Text("Video")),
        body: Stack(
          children: [



            Padding(
              padding:  EdgeInsets.symmetric(horizontal: widget.controller.value.aspectRatio > 1 ? size.width * 0.1 :size.width * 0.04,vertical:  widget.controller.value.aspectRatio > 1 ?size.height * 0.05 : size.height * 0.12),
              child: Center(
                child: AspectRatio(
                  aspectRatio: widget.controller.value.aspectRatio,
                    child: VideoPlayer(widget.controller)),
              ),
            ),

            InkWell(
              onTap: (){
                SystemChrome.setPreferredOrientations(
                    [DeviceOrientation.portraitUp]);
                Navigator.pop(context);
              },
              child: Padding(
                padding:  EdgeInsets.only(left: size.width * 0.015,top: size.height * 0.01),
                child: Icon(
                  Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios_outlined,
                  size: widget.controller.value.aspectRatio > 1 ? size.width * 0.05 : size.width * 0.09,
                  color: AppColors.primaryColor,
                ),
              ),
            )


          ],
        ),
      ),
    );
  }
}
