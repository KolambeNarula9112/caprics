import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/mediaPlayers/pod_video_player.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';
import 'package:vimeo_player_flutter/vimeo_player_flutter.dart';

class QRContent extends StatefulWidget {
  final dynamic qrContentItem;

  const QRContent({required this.qrContentItem, super.key});

  @override
  State<QRContent> createState() => _QRContentState();
}

class _QRContentState extends State<QRContent> {
  late final dynamic qrContentItem;

  @override
  void initState() {
    super.initState();
    qrContentItem = widget.qrContentItem;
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
                  qrContentItem['contentId']['videoType'] == 'Vimeo'?
                  SizedBox(
                      height: 230,
                      width: double.maxFinite,
                      child: VimeoPlayer(videoId: qrContentItem['contentId']['contentUrl'].toString().split('/').toList().last)
                  ):
                  PodVideoPlayerWidget(
                      podPlayerController: initializePodPlayer(
                          qrContentItem['contentId']['videoType'] == 'Youtube'?
                          PodPlayerVideoSource.youtube: PodPlayerVideoSource.network,
                          qrContentItem['contentId']['contentUrl'], true),
                  ),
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
