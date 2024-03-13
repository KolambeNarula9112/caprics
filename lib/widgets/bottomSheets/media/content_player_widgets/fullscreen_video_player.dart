import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/bottomSheets/media/content_player_widgets/youtube_player.dart';
import 'package:caprics/widgets/mediaPlayers/audio_player_view.dart';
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
  late DashboardContentModel currentDashboardContentModel;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<FloatingPlayerWidgetProvider>(context, listen: false);
    currentDashboardContentModel = provider.contentQueueGetter[0];
    initializeControllerBySource();
  }

  addListener() {

    // podPlayerController = initializePodPlayer(PodPlayerVideoSource.network, provider.contentQueueGetter[0].contentUrl, true);
    podPlayerController.addListener(() {
      if(podPlayerController.isVideoPlaying &&
          podPlayerController.currentVideoPosition == podPlayerController.totalVideoLength &&
          provider.contentQueue.length > 1) {
        podPlayerController.dispose();
        currentDashboardContentModel = provider.contentQueue[1];
        provider.removeItemFromContentQueue();
      }
    });
  }

  initializeControllerBySource() {
    if(currentDashboardContentModel.contentUrl != null) {
      if(currentDashboardContentModel.videoType == 'Youtube') {
        podPlayerController = initializePodPlayer(PodPlayerVideoSource.youtube,
            currentDashboardContentModel.contentUrl, true);
      }
      else if(currentDashboardContentModel.videoType == 'Vimeo') {
        podPlayerController = initializePodPlayer(PodPlayerVideoSource.vimeo,
            currentDashboardContentModel.contentUrl, true);
      } else {
        podPlayerController = initializePodPlayer(PodPlayerVideoSource.network,
            currentDashboardContentModel.contentUrl, true);
      }
    }
    addListener();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Consumer<FloatingPlayerWidgetProvider>(builder: (context, value, child) {
          return  SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () async {
                    // watchedDuration = podPlayerController.currentVideoPosition;
                    // provider.setWatchedDuration(watchedDuration!);
                    debugPrint('###watchedDuration ${watchedDuration?.inHours}');
                    debugPrint('###watchedDuration ${watchedDuration?.inMinutes}');
                    debugPrint('###watchedDuration ${watchedDuration?.inSeconds}');
                    debugPrint('###watchedDuration ${watchedDuration?.inMilliseconds}');
                    // podPlayerController.pause();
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
                      painter: MediaBottomSheetPainter(),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text('Tap here to collapse', style: setTextStyle(14, FontWeight.w400),),
                      ),
                    ),
                  ),
                ),
                currentDashboardContentModel.contentType == 'Video' &&
                    podPlayerController.isInitialised ?
                PodVideoPlayerWidget(podPlayerController: podPlayerController):
                Center(
                  child: Container(
                    width: double.maxFinite,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.7),
                          borderRadius:
                          const BorderRadius.all(Radius.circular(16))),
                      child: Column(
                        children: [
                          ControlButtons(
                              sourceUrl: Constants.capricsUploadsAPI +
                                  (currentDashboardContentModel.contentUrl ?? '')
                          )
                        ],
                      )
                  ),
                ),
                // ControlButtons(
                //     sourceUrl: Constants.capricsUploadsAPI +
                //     (currentDashboardContentModel.contentUrl ?? '')
                // ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      Text(
                        currentDashboardContentModel.title ?? 'Title',
                        style: setTextStyle(18, FontWeight.w600),
                      ),
                      Text(
                        currentDashboardContentModel.description ?? 'Description',
                        style: setTextStyle(15, FontWeight.w500),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
                if (value.contentQueue.length > 1)
                  Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.withOpacity(0.1)),
                        color: Colors.grey[100],
                        borderRadius: const BorderRadius.only(topRight: Radius.circular(8), topLeft: Radius.circular(8))
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                              'Up Next',
                              style: setTextStyle(16, FontWeight.w600, appColorBlue).copyWith(fontStyle: FontStyle.italic)
                          ),
                        ),
                      ],
                    ),
                  ),
                if (value.contentQueue.length > 1)
                  Flexible(
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.withOpacity(0.1)),
                          color: Colors.grey[100],
                          borderRadius: const BorderRadius.only(bottomRight: Radius.circular(8), bottomLeft: Radius.circular(8))
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: (value.contentQueue.length-1),
                        itemBuilder: (context, index) {
                          var item = value.contentQueue[index+1];
                          return Card(
                            surfaceTintColor: Colors.white,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: AspectRatio(
                                    aspectRatio: 16 / 9,
                                    child: item.thumbnail != null
                                        ? ClipRRect(
                                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                        child: Image.network(Constants.capricsUploadsAPI + item.thumbnail!.fileName!, fit: BoxFit.cover,)
                                    )
                                        : ClipRRect(
                                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                        child: Image.asset('assets/images/media1.png', fit: BoxFit.cover,)
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  flex: 8,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item.title!, style: setTextStyle(15, FontWeight.w500),),
                                      Text(item.description!, style: setTextStyle(13, FontWeight.w400),)
                                    ],
                                  ),
                                )
                              ],
                            ),
                          );
                        }
                    ),
                  ),
                )
              ],
            ),
          );
          // return CustomScrollView(
          //   physics: NeverScrollableScrollPhysics(),
          //   slivers: [
          //     SliverToBoxAdapter(
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           IconButton(
          //             onPressed: () async {
          //               watchedDuration = podPlayerController.currentVideoPosition;
          //               provider.setWatchedDuration(watchedDuration!);
          //               debugPrint('###watchedDuration ${watchedDuration?.inHours}');
          //               debugPrint('###watchedDuration ${watchedDuration?.inMinutes}');
          //               debugPrint('###watchedDuration ${watchedDuration?.inSeconds}');
          //               debugPrint('###watchedDuration ${watchedDuration?.inMilliseconds}');
          //               podPlayerController.pause();
          //               await Future.delayed(const Duration(milliseconds: 500));
          //               value.setHeightOfBottomSheet(60);
          //             },
          //             icon: const Icon(Icons.keyboard_arrow_down_rounded),
          //           ),
          //           Visibility(
          //             visible: showTooltip,
          //             child: Padding(
          //               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          //               child: CustomPaint(
          //                 size: const Size(400, 400),
          //                 painter: CurvedPainter(),
          //                 child: Padding(
          //                   padding: const EdgeInsets.all(10),
          //                   child: Text('Tap here to collapse', style: setTextStyle(14, FontWeight.w400),),
          //                 ),
          //               ),
          //             ),
          //           ),
          //           Container(
          //             child: PodVideoPlayerWidget(
          //                 podPlayerController: podPlayerController),
          //           ),
          //           Padding(
          //             padding: const EdgeInsets.symmetric(horizontal: 20),
          //             child: Column(
          //               children: [
          //                 const SizedBox(height: 10),
          //                 Text(
          //                   currentDashboardContentModel.title ?? 'Title',
          //                   style: setTextStyle(18, FontWeight.w600),
          //                 ),
          //                 Text(
          //                   currentDashboardContentModel.description ?? 'Description',
          //                   style: setTextStyle(15, FontWeight.w500),
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //     if (value.contentQueue.length > 1)
          //       SliverToBoxAdapter(
          //       child: Column(
          //         children: [
          //           Padding(
          //             padding: const EdgeInsets.symmetric(vertical: 10),
          //             child: Card(
          //               shape: RoundedRectangleBorder(
          //                   borderRadius: BorderRadius.circular(5)
          //               ),
          //               child: Padding(
          //                 padding: const EdgeInsets.all(8),
          //                 child: Column(
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   children: [
          //                     Text(
          //                         'Up Next',
          //                         style: setTextStyle(16, FontWeight.w600, appColorBlue).copyWith(fontStyle: FontStyle.italic)
          //                     ),
          //                     // SingleChildScrollView( // Wrap your ListView.builder with SingleChildScrollView
          //                     //   physics: NeverScrollableScrollPhysics(), // Set physics to NeverScrollableScrollPhysics
          //                     //   child: Column(
          //                     //     children: List.generate((value.contentQueue.length - 1) * 5, (index) {
          //                     //
          //                     //     }),
          //                     //   ),
          //                     // ),
          //                     Expanded(
          //                       // height: 500,
          //                       child: ListView.builder(
          //                         shrinkWrap: true,
          //                         itemCount: (value.contentQueue.length - 1) * 5,
          //                         itemBuilder: (context, index) {
          //                           var item = value.contentQueue[1];
          //                           return Card(
          //                             surfaceTintColor: Colors.white,
          //                             child: Row(
          //                               crossAxisAlignment: CrossAxisAlignment.start,
          //                                       children: [
          //                                         Expanded(
          //                                           flex: 5,
          //                                           child: AspectRatio(
          //                                             aspectRatio: 16 / 9,
          //                                             child: item.thumbnail != null
          //                                                 ? ClipRRect(
          //                                                 borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
          //                                                 child: Image.network(Constants.capricsUploadsAPI + item.thumbnail!.fileName!, fit: BoxFit.cover,)
          //                                             )
          //                                                 : ClipRRect(
          //                                                 borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
          //                                                 child: Image.asset('assets/images/media1.png', fit: BoxFit.cover,)
          //                                             ),
          //                                           ),
          //                                         ),
          //                                         const SizedBox(width: 4),
          //                                         Expanded(
          //                                           flex: 8,
          //                                           child: Column(
          //                                             mainAxisAlignment: MainAxisAlignment.start,
          //                                             crossAxisAlignment: CrossAxisAlignment.start,
          //                                             children: [
          //                                               Text(item.title!, style: setTextStyle(15, FontWeight.w500),),
          //                                               Text(item.description!, style: setTextStyle(13, FontWeight.w400),)
          //                                             ],
          //                                           ),
          //                                         )
          //                                       ],
          //                                     ),
          //                                   );
          //                         },
          //                       ),
          //                     ),
          //                   ],
          //                 ),
          //               ),
          //             ),
          //           )
          //
          //         ],
          //       ),
          //     )
          //   ],
          // );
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
