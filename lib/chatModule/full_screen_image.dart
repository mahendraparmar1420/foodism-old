// import 'package:flutter/material.dart';
// import 'package:chewie/chewie.dart';
// import 'package:foodism/Utils/app_utils.dart';
// import 'package:video_player/video_player.dart';
//
// import '../Constraint/color_constraint.dart';
// import '../Constraint/font_constraint.dart';
//
// class FullScreenImage extends StatefulWidget {
//   final String? url;
//   final String? type;
//   final String? userName;
//   const FullScreenImage({Key? key, this.url, this.type,this.userName}) : super(key: key);
//
//   @override
//   State<FullScreenImage> createState() => _FullScreenImageState();
// }
//
// class _FullScreenImageState extends State<FullScreenImage> {
//   late VideoPlayerController _videoPlayerController;
//   late ChewieController _chewieController;
//   Future? _initializeVideoPlayerFuture;
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.type != 'image') {
//       initializePlayer();
//     }
//   }
//
//   @override
//   void dispose() {
//     if (widget.type != 'image') {
//       _videoPlayerController.pause();
//       _chewieController.pause();
//       _videoPlayerController.dispose();
//       _chewieController.dispose();
//     }
//     super.dispose();
//   }
//
//   Future<void> initializePlayer() async {
//     _videoPlayerController = VideoPlayerController.network(widget.url
//         .toString());
//
//     _chewieController = ChewieController(
//       videoPlayerController: _videoPlayerController,
//       autoPlay: true,
//       looping: true,
//       allowedScreenSleep: false,
//       autoInitialize: true,
//       showControlsOnInitialize: true,
//       showControls: true,
//       aspectRatio: _videoPlayerController.value.aspectRatio,
//     );
//
//     await _videoPlayerController.initialize();
//     _initializeVideoPlayerFuture =
//         _videoPlayerController.initialize().then((_) {
//           // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
//           setState(() {});
//         });
//
//     _videoPlayerController.play();
//     _chewieController.play();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//   //  ProgressDialog pd = ProgressDialog(context: context);
//     var size = MediaQuery.of(context).size;
//     return Scaffold(
//       appBar: AppBar( titleSpacing: 0.0,
//         // backgroundColor: AppColors.appBarColor,
//         elevation: 2,
//         leading: Container(
//             child: InkWell(
//                 onTap: () {
//                 AppUtils.instance.popScreen(context);
//                 },
//                 child: Icon(
//                   Icons.arrow_back,
//                   size: size.width * 0.07,
//                 ))),
//         title: Text(
//           widget.userName.toString(),
//           style: TextStyle(fontFamily: AppFont.latoSemiBold),
//         ),
//         backgroundColor: AppColors.textFontColor2,),
//       body: Center(
//         child: widget.type == "image"
//          ? Image.network(
//
//             widget.url!, fit: BoxFit.fill, width: size.width,
//
//       loadingBuilder: (BuildContext context, Widget child,
//           ImageChunkEvent? loadingProgress) {
//         if (loadingProgress == null) {
//           return child;
//         }
//         /// If Data Loading then Showing this
//         return Center(child: CircularProgressIndicator(color: AppColors.textFontColor2,));
//       },
//       /// If Image Network URL Not Found then Show this
//       errorBuilder:  (context, url, error) => new Icon(Icons.error_outline_outlined,color: AppColors.primaryColor,),
//     )
//             : AspectRatio(
//           aspectRatio: _videoPlayerController.value.aspectRatio,
//           child: Stack(
//             alignment: Alignment.bottomCenter,
//             children: <Widget>[
//               //VideoPlayer(_controller),
//               Container(
//                 color: Colors.black,
//                 child: FutureBuilder(
//                   future: _initializeVideoPlayerFuture,
//                   builder: (context, snapshot) {
//                     if (snapshot.connectionState ==
//                         ConnectionState.waiting) {
//                       return const Center(
//                         child: CircularProgressIndicator(
//                           color: Colors.amberAccent,
//                         ),
//                       );
//                     }
//                     else {
//                       return Chewie(controller: _chewieController);
//                     }
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'dart:io';

import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:video_player/video_player.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_constraint.dart';
import '../Screen/Home_screen/Helper/custom_video_controller.dart';

class FullScreenImage extends StatefulWidget {
  final String? url;
  final String? type;
  final String? userName;
  const FullScreenImage({Key? key, this.url, this.type,this.userName}) : super(key: key);

  @override
  State<FullScreenImage> createState() => _FullScreenImageState();
}

class _FullScreenImageState extends State<FullScreenImage> {
  late ChewieController _chewieController;
  Future? _initializeVideoPlayerFuture;
  late final BetterVideoPlayerController controller;

  @override
  void initState() {
    super.initState();
    if (widget.type != 'image') {
      initializePlayer();
    }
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
    return Scaffold(
      appBar: AppBar( titleSpacing: 0.0,
          backgroundColor: AppColors.scaffoldBackGroundColor,
        // backgroundColor: AppColors.appBarColor,
        elevation: 0.0,
        centerTitle: false,
        leadingWidth: size.width * 0.1,
        leading: InkWell(
            onTap: () {
              AppUtils.instance.popScreen(context);
            },
            child: Icon(
              Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios_outlined,
              size: size.width * 0.08,
              color: AppColors.primaryColor,
            )),
        title: Text(
          widget.userName.toString(),
          style: TextStyle(
            fontFamily: AppFont.latoRegular,letterSpacing: 0.5,
            fontSize: size.width * 0.055,
            color: AppColors.appBarBlackText,
            fontWeight: FontWeight.w600,),
      ),
       ),
      body: Center(
        child: widget.type == "image"
            ? Image.network(
          widget.url!,
          loadingBuilder: (BuildContext context, Widget child,
              ImageChunkEvent? loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }
            /// If Data Loading then Showing this
            return Center(child: CircularProgressIndicator(color: AppColors.textFontColor2,));
          },
          /// If Image Network URL Not Found then Show this
         // errorBuilder:  (context, url, error) => new Icon(Icons.error_outline_outlined,color: AppColors.primaryColor,),
        )
            :  ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
          //  height: size.height * 0.4,
            child: BetterVideoPlayer(
              controller: controller,
              configuration: const BetterVideoPlayerConfiguration(
                allowedScreenSleep: false,
                // placeholder: Image.network(
                //   kTestVideoThumbnail,
                //   fit: BoxFit.contain,
                // ),
                controls: CustomControls(isFullScreen: false),
                fullScreenControls:
                CustomControls(isFullScreen: true),
              ),
              dataSource: BetterVideoPlayerDataSource(
                  BetterVideoPlayerDataSourceType.network,
                 widget.url.toString(),
                 // "${StringConstraint.s3ImageURL}/${widget.recipeList.recipeStep!.isEmpty ? "" : "${widget.recipeList.recipeStep![0].file![0] == "/" ? widget.recipeList.recipeStep![0].file!.substring(1,widget.recipeList.recipeStep![0].file!.length)  : widget.recipeList.recipeStep![0].file! }"}"),
            ),
            ),
        ),
      ),
      )
    );
  }
}
