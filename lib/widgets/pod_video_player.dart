import 'package:caprics/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';

class PodVideoPlayerWidget extends StatefulWidget {
  final PodPlayerController podPlayerController;
  const PodVideoPlayerWidget({
    required this.podPlayerController,
    super.key
  });

  @override
  State<PodVideoPlayerWidget> createState() => _PodVideoPlayerWidgetState();
}

class _PodVideoPlayerWidgetState extends State<PodVideoPlayerWidget> {


  @override
  void initState() {
    super.initState();
  }


  @override
  void dispose() {
    debugPrint('!@#in pod dispose');
    widget.podPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PodVideoPlayer(
      controller: widget.podPlayerController,
      alwaysShowProgressBar: false,
      podProgressBarConfig: PodProgressBarConfig(
          playingBarColor: appColorYellow,
          circleHandlerColor: appColorYellow,
          bufferedBarColor: const Color.fromRGBO(255, 255, 255, 0.38),
          padding: const EdgeInsets.all(10)),
    );
  }
}
