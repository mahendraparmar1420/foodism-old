import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/material.dart';

import '../Home_screen/Helper/custom_video_controller.dart';

class VideoPlayerOwn extends StatefulWidget {
  const VideoPlayerOwn({Key? key,required this.path}) : super(key: key);


  final String path;


  @override
  State<VideoPlayerOwn> createState() => _VideoPlayerOwnState();
}

class _VideoPlayerOwnState extends State<VideoPlayerOwn> {

   BetterVideoPlayerController controller =  BetterVideoPlayerController();

   @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.removeListener(() { });
    controller.dispose();

   }

  @override
  Widget build(BuildContext context) {
    return BetterVideoPlayer(
        controller: controller,
        configuration:
        BetterVideoPlayerConfiguration(
          controls: CustomControls(
              isFullScreen: false),
          fullScreenControls: CustomControls(
              isFullScreen: true),
        ),
        dataSource:  BetterVideoPlayerDataSource(
          BetterVideoPlayerDataSourceType.network,
          // "${StringConstraint.s3ImageURL}/users/312/recipes/videos/mixkit-ingredients-for-a-healthy-breakfast-3795-medium.mp4",
          widget.path,
        ));
  }
}
