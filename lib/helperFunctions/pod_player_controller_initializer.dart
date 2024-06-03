import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';

initializePodPlayer(source, videoPath, autoPlay) {
  debugPrint('@@@ $videoPath');
  switch(source) {
    case PodPlayerVideoSource.youtube:
      debugPrint('@@@ entered youtube');
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.youtube(
              videoPath.toString().split('/').toList().last, live: false),
          podPlayerConfig: PodPlayerConfig(
              autoPlay: autoPlay,
              videoQualityPriority: [1080, 720, 360]
          )
      )..initialise();
    case PodPlayerVideoSource.vimeo:
      String id = videoPath.toString().split('/').toList().last;
      debugPrint('@@@ entered vimeo $id');
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.vimeo(
              id),
          podPlayerConfig: PodPlayerConfig(
              autoPlay: autoPlay,
              videoQualityPriority: [1080, 720, 360]
          )
      )..initialise();
    default:

      String uri = videoPath.contains('s3')? videoPath: (Constants.capricsUploadsAPI + videoPath);
      debugPrint('@@@ entered network $uri');
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.network(
              uri,
              // videoPlayerOptions: VideoPlayerOptions()
          ),
          podPlayerConfig: PodPlayerConfig(
              autoPlay: autoPlay,
              // videoQualityPriority: [1080, 720, 360]
          )
      )..initialise();
  }
}
