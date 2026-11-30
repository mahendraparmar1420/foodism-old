// import 'package:flutter/material.dart';
// import 'package:flutter_vlc_player/flutter_vlc_player.dart';
// import 'package:foodism/Utils/vlc_player_with_controls.dart';
//
// class VLCPlayerVideo extends StatefulWidget {
//   const VLCPlayerVideo({Key? key,
//     required this.videoURL,
//   }) : super(key: key);
//   final String videoURL;
//
//   @override
//   State<VLCPlayerVideo> createState() => _VLCPlayerVideoState();
// }
//
// class _VLCPlayerVideoState extends State<VLCPlayerVideo> {
//   bool showPlayerControls = true;
//   late VlcPlayerController _controller;
//
//
//   @override
//   void initState() {
//     _controller = VlcPlayerController.network(
//       "",
//       hwAcc: HwAcc.full,
//       options: VlcPlayerOptions(
//         advanced: VlcAdvancedOptions([
//           VlcAdvancedOptions.networkCaching(2000),
//         ]),
//         subtitle: VlcSubtitleOptions([
//           VlcSubtitleOptions.boldStyle(true),
//           VlcSubtitleOptions.fontSize(30),
//           VlcSubtitleOptions.outlineColor(VlcSubtitleColor.yellow),
//           VlcSubtitleOptions.outlineThickness(VlcSubtitleThickness.normal),
//           // works only on externally added subtitles
//           VlcSubtitleOptions.color(VlcSubtitleColor.navy),
//         ]),
//         http: VlcHttpOptions([
//           VlcHttpOptions.httpReconnect(true),
//         ]),
//         rtp: VlcRtpOptions([
//           VlcRtpOptions.rtpOverRtsp(true),
//         ]),
//       ),
//     );
//     super.initState();
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: showPlayerControls ? 400 : 300,
//       child: VlcPlayerWithControls(
//         controller: controllers[index],
//       ),
//     );
//   }
// }
