import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class VideoPlayerView extends StatefulWidget {
  final String url;
  final DataSourceType dataSourceType;
  const VideoPlayerView({super.key, required this.url, required this.dataSourceType});

  @override
  State<VideoPlayerView> createState() => _VideoPlayerViewState();
}

class _VideoPlayerViewState extends State<VideoPlayerView> {

  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;

  @override
  void initState() {
    super.initState();
    videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(widget.url),
    );
    chewieController = ChewieController(
        autoPlay: false,
        autoInitialize: true,
        allowedScreenSleep: false,
        startAt: const Duration(milliseconds: 900),
        zoomAndPan: true,
        customControls: const CupertinoControls(backgroundColor: Colors.transparent, iconColor: Colors.white,),
        videoPlayerController: videoPlayerController,
        aspectRatio: 16/9
    );
    WakelockPlus.enable();
  }


  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16/9,
      child: Chewie(controller: chewieController,),
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    videoPlayerController.dispose();
    chewieController.dispose();
    WakelockPlus.disable();
    super.dispose();
  }
}
