import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/mediaPlayers/video_player_view.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

courseThumbnailWidget(dataType, fileName, aspectRatio) {
  // debugPrint('filetype: $dataType');
  switch (dataType) {
    case 'png':
    case 'jpeg':
    case 'jpg':
    case 'gif':
      return AspectRatio(
        aspectRatio: aspectRatio,
        child: Image.network(
          Constants.capricsUploadsAPI + fileName,
          fit: BoxFit.cover,
        ),
      );
    case 'mp4':
      return VideoPlayerView(
          url: Constants.capricsUploadsAPI + fileName,
          dataSourceType: DataSourceType.network,
          aspectRatio: aspectRatio,
        startDuration: Duration(milliseconds: 0),
      );
  }
}
