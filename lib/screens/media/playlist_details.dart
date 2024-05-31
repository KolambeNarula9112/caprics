import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/mediaPlayers/audio_player_view.dart';
import 'package:caprics/widgets/mediaPlayers/pod_video_player.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';
import 'package:vimeo_player_flutter/vimeo_player_flutter.dart';

class PlaylistDetails extends StatefulWidget {
  final Playlist playlist;

  const PlaylistDetails({required this.playlist, super.key});

  @override
  State<PlaylistDetails> createState() => _PlaylistDetailsState();
}

class _PlaylistDetailsState extends State<PlaylistDetails> {
  late Playlist playlist;

  @override
  void initState() {
    super.initState();
    playlist = widget.playlist;
  }


  @override
  Widget build(BuildContext context) {
    return Consumer<FloatingPlayerWidgetProvider>(
      builder: (context, floatingPlayer, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: CustomScrollView(
            slivers: [
              getBackButtonSliverAppBar(context, playlist.playlistName),
              // SliverToBoxAdapter(
              //   child: Padding(
              //     padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.7, right: 20),
              //     child: yellowRoundedButton(() {
              //
              //     }, 'Play'),
              //   ),
              // ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    var item = playlist.contents?[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                      child: GestureDetector(
                        onTap: () {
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
                          showModalBottomSheet(
                              isScrollControlled: true,
                              useSafeArea: true,
                              shape: const RoundedRectangleBorder(),
                              backgroundColor: Colors.white,
                              context: context, builder: (context) {
                                return SizedBox(
                                  width: double.maxFinite,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      const SizedBox(height: 20),
                                      item.contentType == 'Video'?
                                      (item.videoType == 'Vimeo'?
                                      AspectRatio(
                                          aspectRatio: 16/9,
                                          child: VimeoPlayer(videoId: item.contentUrl.toString().split('/').toList().last)
                                      ):
                                      PodVideoPlayerWidget(podPlayerController: podPlayerController!)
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
                                      )

                                    ],
                                  ),
                                );
                              },
                          );
                        },
                        child: Card(
                          surfaceTintColor: Colors.white,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 5,
                                child: AspectRatio(
                                  aspectRatio: 16/9,
                                  child: item?.thumbnail != null?
                                  ClipRRect(
                                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                      child: Image.network(
                                        item!.thumbnail!.fileName!.contains('s3')?
                                        item.thumbnail!.fileName! :
                                        Constants.capricsUploadsAPI + item.thumbnail!.fileName!, fit: BoxFit.cover,)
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
                                    Text(item!.title!, style: setTextStyle(15, FontWeight.w500),),
                                    Text(item.description!, style: setTextStyle(13, FontWeight.w400),)
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: playlist.contents?.length,
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
