import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/painter.dart';
import 'package:caprics/widgets/mediaPlayers/pod_video_player.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class FullScreenVideoPlayer extends StatefulWidget {
  const FullScreenVideoPlayer({super.key});

  @override
  State<FullScreenVideoPlayer> createState() => _FullScreenVideoPlayerState();
}

class _FullScreenVideoPlayerState extends State<FullScreenVideoPlayer> {
  late PodPlayerController podPlayerController;
  late FloatingPlayerWidgetProvider provider;
  bool showTooltip = false;
  Duration? watchedDuration;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<FloatingPlayerWidgetProvider>(context, listen: false);
    getController();
  }

  getController() {
    podPlayerController = initializePodPlayer(PodPlayerVideoSource.network, provider.videoQueueGetter[0], true);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Consumer<FloatingPlayerWidgetProvider>(builder: (context, value, child) {
          return SingleChildScrollView(
            child: SizedBox(
              width: double.maxFinite,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () async{
                      watchedDuration = podPlayerController.currentVideoPosition;
                      provider.setWatchedDuration(watchedDuration!);
                      debugPrint('###watchedDuration ${watchedDuration?.inHours}');
                      debugPrint('###watchedDuration ${watchedDuration?.inMinutes}');
                      debugPrint('###watchedDuration ${watchedDuration?.inSeconds}');
                      debugPrint('###watchedDuration ${watchedDuration?.inMilliseconds}');
                      podPlayerController.pause();
                      await Future.delayed(const Duration(milliseconds: 500));
                      value.setHeightOfBottomSheet(60);
                    },
                    icon: const Icon(Icons.keyboard_arrow_down_rounded),
                  ),
                  Visibility(
                    visible: showTooltip,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: CustomPaint(
                        size: const Size(400, 400),
                        painter: CurvedPainter(),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text('Tap here to collapse', style: setTextStyle(14, FontWeight.w400),),
                        ),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: PodVideoPlayerWidget(
                            podPlayerController: podPlayerController),
                      )
                    ],
                  )
                ],
              ),
            ),
          );
        }),
        onWillPop: () async {
          setState(() {
            showTooltip = true;
          });
          await Future.delayed(const Duration(seconds: 2));
          setState(() {
            showTooltip =false;
          });
          return false;
        }
    );
  }
}
