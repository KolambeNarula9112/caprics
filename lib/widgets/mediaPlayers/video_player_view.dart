import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class VideoPlayerView extends StatefulWidget {
  final String url;
  final double aspectRatio;
  final DataSourceType dataSourceType;
  final bool autoPlay;
  final Duration startDuration;

  const VideoPlayerView({
    super.key,
    required this.url,
    required this.aspectRatio,
    required this.dataSourceType,
    required this.startDuration,
    this.autoPlay = false,
  });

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
        showControlsOnInitialize: false,
        showControls: false,
        autoPlay: widget.autoPlay,
        autoInitialize: true,
        allowedScreenSleep: false,
        startAt: widget.startDuration,
        zoomAndPan: true,
        customControls: const CupertinoControls(
          backgroundColor: Colors.transparent,
          iconColor: Colors.white,
        ),
        videoPlayerController: videoPlayerController,
        aspectRatio: widget.aspectRatio);
    WakelockPlus.enable();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.grey[200],
        child: Chewie(
          controller: chewieController,
        ));
  }

  @override
  void dispose() {
    debugPrint('in dispose of video player');
    chewieController.videoPlayerController.position.then((value) {
      Provider.of<FloatingPlayerWidgetProvider>(context, listen: false).setWatchedDuration(value!);
    });
    videoPlayerController.dispose();
    chewieController.dispose();
    WakelockPlus.disable();
    super.dispose();
  }
}
