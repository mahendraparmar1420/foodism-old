import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/string_constraint.dart';


class VideoPlayerWidget extends StatefulWidget {
  const VideoPlayerWidget({Key? key,required this.url}) : super(key: key);
  final String? url;

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  Future<void>? _initializeVideoPlayerFuture;
  VideoPlayerController? _videoPlayerController;

  @override
  void initState() {
    _videoPlayerController = VideoPlayerController.network("${StringConstraint.s3ProfileRecipe}/${widget.url}");
    // _videoPlayerController = VideoPlayerController.network("${StringConstraint.s3PrefixVideoURL}${widget.url}/index.m3u8");
    _initializeVideoPlayerFuture =
        _videoPlayerController!.initialize().then((value) {
          _videoPlayerController!.play();
          _videoPlayerController!.setLooping(true);
        });    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _initializeVideoPlayerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return AspectRatio(
              aspectRatio: _videoPlayerController!.value.aspectRatio,
              child: VideoPlayer(_videoPlayerController!),
            );
          } else {
            return AspectRatio(
              aspectRatio: _videoPlayerController!.value.aspectRatio,
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryColor,
                ),
              ),
            );
          }
        });
  }
}
