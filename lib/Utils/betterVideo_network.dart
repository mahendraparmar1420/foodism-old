import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/material.dart';

import '../Screen/Home_screen/Helper/custom_video_controller.dart';

class BetterVideoPLayerNetwork extends StatefulWidget {
  const BetterVideoPLayerNetwork({Key? key, required this.url}) : super(key: key);

  final String url;

  @override
  State<BetterVideoPLayerNetwork> createState() => _BetterVideoPLayerNetworkState();
}

class _BetterVideoPLayerNetworkState extends State<BetterVideoPLayerNetwork> {

  @override
  void initState() {
    super.initState();
    controller = BetterVideoPlayerController();
  }

  @override
  void dispose() {
    super.dispose();
    controller.removeListener(() {});
    controller.dispose();
  }

  late final BetterVideoPlayerController controller;

  @override
  Widget build(BuildContext context) {
    print("URL : ${widget.url}");
    return BetterVideoPlayer(
        controller: controller,
        configuration: BetterVideoPlayerConfiguration(
          controls: CustomControls(isFullScreen: false),
          fullScreenControls: CustomControls(isFullScreen: true),
        ),
        dataSource: BetterVideoPlayerDataSource(
            BetterVideoPlayerDataSourceType.network, widget.url));
  }
}
