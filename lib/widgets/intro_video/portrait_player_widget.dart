// import 'package:caprics/widgets/intro_video/video_player_fullscreen_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
//
// class PortraitPlayerWidget extends StatefulWidget {
//   const PortraitPlayerWidget({super.key});
//
//   @override
//   _PortraitPlayerWidgetState createState() => _PortraitPlayerWidgetState();
// }
//
// class _PortraitPlayerWidgetState extends State<PortraitPlayerWidget> {
//   late VideoPlayerController controller;
//
//   @override
//   void initState() {
//     super.initState();
//
//     controller = VideoPlayerController.asset('intro_video.mp4')
//       ..addListener(() => setState(() {}))
//       ..setLooping(true)
//       ..initialize().then((_) => controller.play());
//   }
//
//   @override
//   void dispose() {
//     controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) =>
//       VideoPlayerFullscreenWidget(controller: controller);
// }