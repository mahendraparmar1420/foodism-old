
import 'package:better_video_player/better_video_player.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Constraint/color_constraint.dart';
class CustomControls extends BetterVideoPlayerControls {
  final bool isFullScreen;

  const CustomControls({Key? key, required this.isFullScreen}) : super(key: key, isFullScreen: isFullScreen);

  @override
  State<StatefulWidget> createState() {
    return CustomControlsState();
  }
}

class CustomControlsState extends BetterVideoPlayerControlsState {
  /// 暂停播放按钮
  Widget buildPlayPause(Function() onTap) {
    final controller = context.watch<BetterVideoPlayerController>();
    return CupertinoButton(
      padding: EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      onPressed: onTap,
      child: controller.value.videoPlayerController?.value.isPlaying ?? false
          ? Icon(Icons.pause_circle_outline,color: Colors.white,size: 30)
          : Icon(Icons.play_circle_outlined,color: Colors.white,size: 30)
    );
  }

  /// Full Screen
  Widget buildExpand(Function() onTap) {
    return CupertinoButton(
      padding: EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      onPressed: onTap,
      child: widget.isFullScreen
          ? Icon(Icons.fullscreen_exit_rounded,color: Colors.white,size: 30)
          :
      Icon(Icons.fullscreen_rounded,color: Colors.white,size: 30)
    );
  }

  /// Build Replay
  Widget buildReplay(VoidCallback onTap) {
    return Container(
      color: Colors.black38,
      child: Center(
        child: Container(
          margin: EdgeInsets.only(bottom: 16),
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: onTap,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: EdgeInsets.all(10),
                  child:Icon(Icons.replay_circle_filled,color: Colors.white,size: 30),
                ),
                Text(
                  "Replay",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build Reply With Pause
  Widget buildCenterPause(VoidCallback onTap) {
    return Center(
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        child: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: onTap,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black26,
            ),
            child: Icon(Icons.play_arrow,color: Colors.white,size: 30)
          ),
        ),
      ),
    );
  }

  /// Wifi中断
  Widget buildWifiInterrupted(VoidCallback onTap) {
    return Container(
      color: Colors.black38,
      child: Center(
        child: Container(
          margin: EdgeInsets.only(bottom: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 20),
                child: Text(
                  "Playing will consume data, confirm to continue playing",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                minSize: 32,
                onPressed: onTap,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.appRedColor,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    child: Text(
                      "Resume Playing",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 发生错误
  Widget buildError(Function() onTap) {
    return Container(
      color: Colors.black38,
      child: Center(
        child: Container(
          margin: EdgeInsets.only(bottom: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 20),
                child: Text(
                  "Unable to connect to the network, please check the network settings and try again",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                minSize: 32,
                onPressed: onTap,
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFFF671F),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    child: Text(
                      "Click to try again",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build Top Bar (Full Screen)
  Widget buildTopBar(Function() onTap) {
    if (widget.isFullScreen)
      return Align(
        alignment: Alignment.topLeft,
        child: CupertinoButton(
          onPressed: onTap,
          child: Container(
            child: const Icon(
              Icons.arrow_back_ios_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
      );
    else
      return SizedBox();
  }

  /// 自定义
  // List<Widget> buildCustomWidgets(bool isHide) {
  //   return [
  //     AnimatedOpacity(
  //       opacity: !isHide ? 1.0 : 0.0,
  //       duration: Duration(milliseconds: 300),
  //       child: Align(
  //         alignment: Alignment.centerLeft,
  //         child: CupertinoButton(
  //           onPressed: null,
  //           child: Container(
  //             width: 40,
  //             height: 40,
  //             decoration: BoxDecoration(
  //               shape: BoxShape.circle,
  //               color: Colors.black26,
  //             ),
  //             child: Icon(Icons.chevron_left, size: 26, color: Colors.amber),
  //           ),
  //         ),
  //       ),
  //     ),
  //     AnimatedOpacity(
  //       opacity: !isHide ? 1.0 : 0.0,
  //       duration: Duration(milliseconds: 300),
  //       child: Align(
  //         alignment: Alignment.centerRight,
  //         child: CupertinoButton(
  //           onPressed: null,
  //           child: Container(
  //             width: 40,
  //             height: 40,
  //             decoration: BoxDecoration(
  //               shape: BoxShape.circle,
  //               color: Colors.black26,
  //             ),
  //             child: Icon(Icons.chevron_right, size: 26, color: Colors.white),
  //           ),
  //         ),
  //       ),
  //     ),
  //   ];
  // }
}