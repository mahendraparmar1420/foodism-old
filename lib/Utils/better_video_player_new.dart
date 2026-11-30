//
// import 'package:better_player/better_player.dart';
// import 'package:flutter/material.dart';
//
// import '../Constraint/string_constraint.dart';
//
// class BetterPlayerNEW extends StatefulWidget {
//   const BetterPlayerNEW({Key? key,required this.videoURL,}) : super(key: key);
//   final String videoURL;
//
//
//
//   @override
//   State<BetterPlayerNEW> createState() => _BetterPlayerNEWState();
// }
//
// class _BetterPlayerNEWState extends State<BetterPlayerNEW> {
//
//   late BetterPlayerController _betterPlayerController;
//
//
//   @override
//   void initState() {
//     BetterPlayerConfiguration betterPlayerConfiguration =
//     BetterPlayerConfiguration(
//       aspectRatio: 16 / 9,
//       fit: BoxFit.contain,
//     );
//     BetterPlayerDataSource dataSource = BetterPlayerDataSource(
//       BetterPlayerDataSourceType.network,
//       "${StringConstraint.s3PrefixVideoURL}${widget.videoURL}/index.m3u8",
//       useAsmsSubtitles: true,
//     );
//     _betterPlayerController = BetterPlayerController(betterPlayerConfiguration);
//     _betterPlayerController.setupDataSource(dataSource);
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     print("${StringConstraint.s3PrefixVideoURL}${widget.videoURL}/index.m3u8");
//     return BetterPlayer(controller: _betterPlayerController);
//   }
// }
