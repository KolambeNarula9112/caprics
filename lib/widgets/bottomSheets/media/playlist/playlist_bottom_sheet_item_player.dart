import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/mediaPlayers/audio_player_view.dart';
import 'package:caprics/widgets/mediaPlayers/pod_video_player.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';
import 'package:vimeo_player_flutter/vimeo_player_flutter.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class PlaylistBottomSheetItemPlayer extends StatefulWidget {
  final Contents item;
  final List<Contents> contents;
  const PlaylistBottomSheetItemPlayer({super.key, required this.item, required this.contents});

  @override
  State<PlaylistBottomSheetItemPlayer> createState() => _PlaylistBottomSheetItemPlayerState();
}

class _PlaylistBottomSheetItemPlayerState extends State<PlaylistBottomSheetItemPlayer> {

  late Contents item;

  @override
  void initState() {
    super.initState();
    item = widget.item;
  }



  @override
  Widget build(BuildContext context) {
    debugPrint('contentent irl ${item.contentUrl.toString().split('/').toList().last}');
    PodPlayerController? podPlayerController;
    if(item.contentUrl != null) {
      if(item.videoType == 'Youtube') {
        podPlayerController = initializePodPlayer(PodPlayerVideoSource.youtube,
            item.contentUrl, true);
      } else if (item.videoType != 'Vimeo'){
        podPlayerController = initializePodPlayer(PodPlayerVideoSource.network,
            item.contentUrl, true);
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, ''),
      body: SafeArea(
        child: SizedBox(
          width: double.maxFinite,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              // IconButton(
              //   onPressed: () async {
              //     popScreen(context);
              //   },
              //   icon: Container(
              //       decoration: const BoxDecoration(
              //         shape: BoxShape.circle,
              //       ),
              //       padding: const EdgeInsets.all(4),
              //       child: const Icon(Icons.arrow_back, size: 20)
              //   ),
              // ),
              item.contentType == 'Video'?
              (item.videoType == 'Vimeo'?
              AspectRatio(
                  aspectRatio: 16/9,
                  child: VimeoPlayer(videoId: item.contentUrl.toString().split('/').toList().last)
              ): (
                  item.videoType == 'Youtube' ?
                  YoutubePlayer(
                    controller: YoutubePlayerController.fromVideoId(
                      videoId: item.contentUrl.toString().split('/').toList().last,
                      autoPlay: false,
                      params: const YoutubePlayerParams(showFullscreenButton: true),
                    ),
                    aspectRatio: 16 / 9,
                  ) :
                  PodVideoPlayerWidget(podPlayerController: podPlayerController!))
              ):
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
                            sourceUrl:
                            (item.contentUrl ?? '').contains('s3')?
                            (item.contentUrl ?? ''):
                            Constants.capricsUploadsAPI + (item.contentUrl ?? '')
                        )
                      ],
                    )
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title ?? '',
                      style: setTextStyle(18, FontWeight.w600),
                    ),
                    Text(
                      item.description ?? '',
                      style: setTextStyle(15, FontWeight.w500),
                    ),
                  ],
                ),
              ),
              const Divider(),
              Flexible(
                child: ListView.builder(
                    shrinkWrap: true,
                    // physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.contents.length,
                    itemBuilder: (context, innerIndex) {
                      return GestureDetector(
                        onTap: () {
                          nextScreenPushWithoutAnimation(context, PlaylistBottomSheetItemPlayer(item: widget.contents[innerIndex], contents: widget.contents));
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          child: Container(
                            decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: AspectRatio(
                                    aspectRatio: 16/9,
                                    child: widget.contents[innerIndex].thumbnail != null?
                                    ClipRRect(
                                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                        child: Image.network(
                                          widget.contents[innerIndex].thumbnail!.fileName!.contains('s3')?
                                          widget.contents[innerIndex].thumbnail!.fileName! :
                                          Constants.capricsUploadsAPI + widget.contents[innerIndex].thumbnail!.fileName!, fit: BoxFit.cover,)
                                    ):
                                    ClipRRect(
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
                                      Text(widget.contents[innerIndex].title!, style: setTextStyle(15, FontWeight.w500),),
                                      Text(widget.contents[innerIndex].description!, style: setTextStyle(13, FontWeight.w400),)
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                ),
              )

            ],
          ),
        ),
      )
    );

  }
}
