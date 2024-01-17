import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/video_player_view.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';
import 'package:video_player/video_player.dart';

class QRContent extends StatefulWidget {
  final dynamic qrContentItem;
  const QRContent({required this.qrContentItem, super.key});

  @override
  State<QRContent> createState() => _QRContentState();
}

class _QRContentState extends State<QRContent> {
  late final dynamic qrContentItem;
  late final PodPlayerController podPlayerController;

  @override
  void initState() {
    super.initState();
    qrContentItem = widget.qrContentItem;
    podPlayerController = initializePodPlayer();
  }

  initializePodPlayer() {
    switch(qrContentItem['contentId']['videoType']) {
      case 'Youtube':
        return PodPlayerController(
            playVideoFrom: PlayVideoFrom.youtube(
                qrContentItem['contentId']['contentUrl']),
          podPlayerConfig: const PodPlayerConfig(
            autoPlay: false,
            videoQualityPriority: [1080, 720, 360]
          )
        )..initialise();
      case 'Vimeo':
        return PodPlayerController(
            playVideoFrom: PlayVideoFrom.vimeo(
                qrContentItem['contentId']['contentUrl'],),
            podPlayerConfig: const PodPlayerConfig(
                autoPlay: false,
                videoQualityPriority: [1080, 720, 360]
            )
        )..initialise();
      default:
        return PodPlayerController(
            playVideoFrom: PlayVideoFrom.network(
                Constants.capricsUploadsAPI + qrContentItem['contentId']['contentUrl']
            ),
            podPlayerConfig: const PodPlayerConfig(
                autoPlay: false,
                videoQualityPriority: [1080, 720, 360]
            )
        )..initialise();
    }
  }


  getContentWidget() {
    switch(qrContentItem['contentId']['contentType']) {
      case 'Video':
        return PodVideoPlayer(
            controller: podPlayerController,
            alwaysShowProgressBar: false,
          podProgressBarConfig: PodProgressBarConfig(
            playingBarColor: appColorYellow,
              circleHandlerColor: appColorYellow,
              bufferedBarColor: const Color.fromRGBO(255, 255, 255, 0.38),
            padding: const EdgeInsets.all(10)
          ),
        );
      default:
        return Container(height: 20, width: 50, color: Colors.red,);
    }
  }

  @override
  void dispose() {
    podPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, qrContentItem['contentId']['title']),
          SliverToBoxAdapter(
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  getContentWidget(),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      qrContentItem['contentId']['description'],
                      style: setTextStyle(16, FontWeight.w500),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

}
