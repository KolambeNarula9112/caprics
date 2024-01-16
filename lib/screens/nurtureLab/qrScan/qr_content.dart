import 'package:caprics/widgets/video_player_view.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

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

  getContentWidget() {
    switch(qrContentItem['contentId']['contentType']) {
      case 'Video':
        return VideoPlayerView(
          url:
          qrContentItem['contentId']['contentUrl'],
          dataSourceType: DataSourceType.network,
        );
      default:
        return Container(height: 20, width: 50, color: Colors.red,);
    }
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
                children: [
                  getContentWidget()
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

}
