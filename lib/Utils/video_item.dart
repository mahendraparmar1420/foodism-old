import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoItems extends StatefulWidget {
  final VideoPlayerController? videoPlayerController;
  final bool? looping;
  final bool? autoplay;
  const VideoItems({Key? key, @required this.videoPlayerController,
    this.looping, this.autoplay,}) : super(key: key);

  @override
  State<VideoItems> createState() => _VideoItemsState();
}

class _VideoItemsState extends State<VideoItems> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
