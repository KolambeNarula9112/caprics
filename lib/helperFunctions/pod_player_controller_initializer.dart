import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';

initializePodPlayer(source, videoPath, autoPlay) {
  debugPrint('@@@ ${videoPath}');
  switch(source) {
    case PodPlayerVideoSource.youtube:
      debugPrint('@@@ entered youtube');
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.youtube(
              "A3ltMaM6noM", live: false),
          podPlayerConfig: PodPlayerConfig(
              autoPlay: autoPlay,
              videoQualityPriority: [1080, 720, 360]
          )
      )..initialise();
    case PodPlayerVideoSource.vimeo:
      debugPrint('@@@ entered vimeo');
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.vimeo(
              videoPath),
          podPlayerConfig: PodPlayerConfig(
              autoPlay: autoPlay,
              videoQualityPriority: [1080, 720, 360]
          )
      )..initialise();
    default:
      debugPrint('@@@ entered network');
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.network(
              Constants.capricsUploadsAPI + videoPath,
            videoPlayerOptions: VideoPlayerOptions(

            )
          ),
          podPlayerConfig: PodPlayerConfig(
              autoPlay: autoPlay,
              videoQualityPriority: [1080, 720, 360]
          )
      )..initialise();
  }
}
