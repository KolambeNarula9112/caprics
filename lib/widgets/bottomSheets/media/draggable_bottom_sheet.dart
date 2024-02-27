import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/bottomSheets/media/content_player_widgets/fullscreen_video_player.dart';
import 'package:caprics/widgets/painter.dart';
import 'package:caprics/widgets/pod_video_player.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/video_player_view.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class DraggableBottomSheet extends StatefulWidget {
  const DraggableBottomSheet({super.key});

  @override
  DraggableBottomSheetState createState() => DraggableBottomSheetState();
}

class DraggableBottomSheetState extends State<DraggableBottomSheet> {
  bool isExpanded = false, showTooltip = false;


  final String url = 'https://vod-progressive.akamaized.net/exp=1708686452~acl=%2Fvimeo-prod-skyfire-std-us%2F01%2F3055%2F16%2F415278112%2F1787882634.mp4~hmac=3a490230130dafd31a226b14e25ce03f5e9d809f8178a76378f0a5a2698f4f34/vimeo-prod-skyfire-std-us/01/3055/16/415278112/1787882634.mp4';


  @override
  void initState() {
    super.initState();
    // getController();
  }




  @override
  Widget build(BuildContext context) {
    return Consumer<FloatingPlayerWidgetProvider>(
          builder: (context, value, child) {
            return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            height: value.getHeightOfBottomSheet,
            decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.0),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 0),
              ),
            ],
            ),
            child: value.getHeightOfBottomSheet == MediaQuery.of(context).size.height?
            FullScreenVideoPlayer():
            (
            value.getHeightOfBottomSheet == 60?
            GestureDetector(
              onTap: () {
                // getController();
                value.setHeightOfBottomSheet(MediaQuery.of(context).size.height);
              },
              child: Container(
                // height: 60,
                width: double.maxFinite,
                // color: Colors.red,
                alignment: AlignmentDirectional.centerStart,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                        width: 100,
                        child: VideoPlayerView(
                            url: url,
                            aspectRatio: 1.4,
                            dataSourceType: DataSourceType.network,
                            autoPlay: true)),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Title',
                            style: setTextStyle(15, FontWeight.w600)),
                        Text('Description',
                            style: setTextStyle(12, FontWeight.w500))
                      ],
                    ),
                    Expanded(child: SizedBox()),
                    IconButton(
                      onPressed: () {
                        value.setBottomPlayerVisibilityStatus(false);
                        value.flushQueue(true);
                      },
                      alignment: AlignmentDirectional.center,
                      icon: Icon(Icons.close, size: 30,),
                    )
                  ],
                ),
              ),
            ):
                SizedBox()
            )
          );
      },
    );
  }
}