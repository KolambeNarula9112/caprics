import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/media/playlist/playlist_items.dart';
import 'package:caprics/widgets/mediaPlayers/audio_player_view.dart';
import 'package:caprics/widgets/mediaPlayers/pod_video_player.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';
import 'package:vimeo_player_flutter/vimeo_player_flutter.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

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
                        Contents item = playlist.contents![index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                      child: GestureDetector(
                        onTap: () {


                          showModalBottomSheet(
                            isScrollControlled: true,
                            useSafeArea: true,
                            shape: const RoundedRectangleBorder(),
                            backgroundColor: Colors.white,
                            barrierColor: Colors.white,
                            context: context,
                            builder: (context) => StatefulBuilder(builder: (context, setState) {
                              debugPrint ('###rebuild ${item.contentUrl}');
                              return PlaylistBottomSheetItemPlayer(item: item, contents: playlist.contents ?? []);
                            }),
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
