import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/screens/media/playlist_player.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.7, right: 20),
                  child: ElevatedButton(
                    onPressed: () {
                      nextScreen(context, PlaylistPlayer(item: playlist.contents![0], contents: playlist.contents ?? []));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: appColorYellow,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Text(
                        'Play',
                        style: setTextStyle(15.0, FontWeight.w600),
                      )
                    ),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        Contents item = playlist.contents![index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                      child: GestureDetector(
                        onTap: () {
                          nextScreen(context, PlaylistPlayer(item: item, contents: playlist.contents ?? []));
                        },
                        child: Card(
                          surfaceTintColor: Colors.white,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 5,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    AspectRatio(
                                      aspectRatio: 16/9,
                                      child: item.thumbnail != null?
                                      ClipRRect(
                                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                          child: Image.network(
                                            item.thumbnail!.fileName!.contains('s3')?
                                            item.thumbnail!.fileName! :
                                            Constants.capricsUploadsAPI + item.thumbnail!.fileName!, fit: BoxFit.cover,)
                                      ):
                                      ClipRRect(
                                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                          child: Image.asset('assets/images/media1.png', fit: BoxFit.cover,)
                                      ),
                                    ),
                                    item.contentType.toString().toLowerCase() == 'video'?
                                    Image.asset(
                                      'assets/icons/playVideo.png',
                                      scale: 1.9,
                                    ):
                                    Image.asset(
                                      'assets/icons/playMusic.png',
                                      scale: 1.9,
                                    )
                                  ],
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
