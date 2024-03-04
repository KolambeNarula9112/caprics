import 'package:caprics/utility/constants.dart';
import 'package:pod_player/pod_player.dart';

initializePodPlayer(source, videoPath, autoPlay) {
  switch(source) {
    case PodPlayerVideoSource.youtube:
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.youtube(
              videoPath),
          podPlayerConfig: PodPlayerConfig(
              autoPlay: autoPlay,
              videoQualityPriority: [1080, 720, 360]
          )
      )..initialise();
    case PodPlayerVideoSource.vimeo:
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.vimeo(
              videoPath),
          podPlayerConfig: PodPlayerConfig(
              autoPlay: autoPlay,
              videoQualityPriority: [1080, 720, 360]
          )
      )..initialise();
    default:
      return PodPlayerController(
          playVideoFrom: PlayVideoFrom.network(
              /*Constants.capricsUploadsAPI + */videoPath,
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
