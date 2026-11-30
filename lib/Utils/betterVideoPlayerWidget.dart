import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../Constraint/string_constraint.dart';
import '../Screen/Home_screen/Helper/custom_video_controller.dart';

class BetterVideoPlayerWidget extends StatefulWidget {
  const BetterVideoPlayerWidget({
    Key? key,
    required this.controller,
    required this.videoURL,
  }) : super(key: key);

  final BetterVideoPlayerController controller;
  final String videoURL;

  @override
  State<BetterVideoPlayerWidget> createState() => _BetterVideoPlayerWidgetState();
}

class _BetterVideoPlayerWidgetState extends State<BetterVideoPlayerWidget> {

  @override
  void initState() {
    getDog();
    super.initState();
  }
  getDog() async {
    var response = await http.get(Uri.parse("${StringConstraint.s3PrefixVideoURL}${widget.videoURL}/index.m3u8"));
    print("Response Bode ==>>>>> ${response.body}");

  }
  @override
  Widget build(BuildContext context) {
    // print("Video URL => ${StringConstraint.s3ImageURL}/$videoURL");
    return BetterVideoPlayer(
      controller: widget.controller,
      configuration: const BetterVideoPlayerConfiguration(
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
          "${StringConstraint.s3ProfileRecipe}/${widget.videoURL}"),
      // "${StringConstraint.s3PrefixVideoURL}${widget.videoURL}/index.m3u8"),
    );
  }
}