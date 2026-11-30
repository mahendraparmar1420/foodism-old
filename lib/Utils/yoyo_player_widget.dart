// import 'package:flutter/material.dart';
// import 'package:lecle_yoyo_player/lecle_yoyo_player.dart';
// import 'package:video_player/video_player.dart';
//
// import '../Constraint/string_constraint.dart';
//
// class YoYoPlayerWidget extends StatelessWidget {
//   const YoYoPlayerWidget({Key? key, required this.videoURL,}) : super(key: key);
//   final String videoURL;
//
//   @override
//   Widget build(BuildContext context) {
//     return YoYoPlayer(
//       allowCacheFile: true,
//       // videoPlayerOptions: VideoPlayerOptions(),
//       aspectRatio: 16 / 9,
//       url: "${StringConstraint.s3PrefixVideoURL}$videoURL/index.m3u8",
//       videoStyle: VideoStyle(
//         playIcon: Icon(Icons.play_arrow,color: Colors.white,),
//         pauseIcon: Icon(Icons.pause,color: Colors.white,),
//         fullscreenIcon: Icon(Icons.fullscreen,color: Colors.white,),
//         // forwardIcon: Icon(Icons.skip_next,color: Colors.white,),
//         // backwardIcon: Icon(Icons.skip_previous,color: Colors.white,),
//       ),
//       videoLoadingStyle: VideoLoadingStyle(loading : Center(child: Text("Loading video")),
//       ),);
//   }
// }
