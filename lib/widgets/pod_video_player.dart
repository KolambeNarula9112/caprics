import 'package:caprics/colors/colors.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';

class PodVideoPlayerWidget extends StatefulWidget {
  final String videoPath, source;
  final bool autoPlay;
  const PodVideoPlayerWidget({required this.videoPath, required this.source, required this.autoPlay, super.key});

  @override
  State<PodVideoPlayerWidget> createState() => _PodVideoPlayerWidgetState();
}

class _PodVideoPlayerWidgetState extends State<PodVideoPlayerWidget> {
  late final String videoPath, source;
  late final PodPlayerController podPlayerController;


  @override
  void initState() {
    super.initState();
    videoPath = widget.videoPath;
    source = widget.source;
    podPlayerController = initializePodPlayer();
  }

  initializePodPlayer() {
    switch(source) {
      case 'Youtube':
        return PodPlayerController(
            playVideoFrom: PlayVideoFrom.youtube(
                videoPath),
            podPlayerConfig: PodPlayerConfig(
                autoPlay: widget.autoPlay,
                videoQualityPriority: [1080, 720, 360]
            )
        )..initialise();
      case 'Vimeo':
        return PodPlayerController(
            playVideoFrom: PlayVideoFrom.vimeo(
              videoPath),
            podPlayerConfig: PodPlayerConfig(
                autoPlay: widget.autoPlay,
                videoQualityPriority: [1080, 720, 360]
            )
        )..initialise();
      default:
        return PodPlayerController(
            playVideoFrom: PlayVideoFrom.network(
                Constants.capricsUploadsAPI + videoPath
            ),
            podPlayerConfig: PodPlayerConfig(
                autoPlay: widget.autoPlay,
                videoQualityPriority: [1080, 720, 360]
            )
        )..initialise();
    }
  }

  @override
  void dispose() {
    podPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PodVideoPlayer(
      controller: podPlayerController,
      alwaysShowProgressBar: false,
      podProgressBarConfig: PodProgressBarConfig(
          playingBarColor: appColorYellow,
          circleHandlerColor: appColorYellow,
          backgroundColor: appColorYellow,
          bufferedBarColor: const Color.fromRGBO(255, 255, 255, 0.38),
          padding: const EdgeInsets.all(10)
      ),
    );
  }
}
