import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/screens/media/playlist_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class ViewAllPlaylists extends StatefulWidget {
  final List<Playlist> playlist;
  const ViewAllPlaylists({super.key, required this.playlist});

  @override
  State<ViewAllPlaylists> createState() => _ViewAllPlaylistsState();
}

class _ViewAllPlaylistsState extends State<ViewAllPlaylists> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'All Playlists'),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.playlist.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.15,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10
                ),
                itemBuilder: (context, index) {
                  final playListItem = widget.playlist[index];
                  if(playListItem.contents != null){
                    return Padding(
                      padding: const EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 0),
                      child: GestureDetector(
                        onTap: () {
                          if(playListItem.contents!.isNotEmpty) {
                            nextScreen(context, PlaylistDetails(playlist: playListItem));
                          } else {
                            showSnackbar(context, 'The playlist is empty. Add content!');
                          }
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 120,
                              child: Stack(
                                clipBehavior: Clip.none,
                                fit: StackFit.expand,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: Colors.yellow,
                                          borderRadius: BorderRadius.circular(20)
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: (playListItem.contents!.isNotEmpty) ?
                                        (playListItem.contents?[0].thumbnail?.fileName != null ?
                                        Image.network(
                                            (playListItem.contents![0].thumbnail!.fileName!).contains('s3')?
                                            (playListItem.contents![0].thumbnail!.fileName!):
                                            Constants.capricsUploadsAPI + (playListItem.contents![0].thumbnail!.fileName!),
                                            fit: BoxFit.cover
                                        ) :
                                        Image.asset('assets/images/media1.png',fit: BoxFit.cover)) :
                                        Image.asset('assets/images/media1.png',fit: BoxFit.cover)
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Container(
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(Radius.circular(12)),
                                          color: appColorBlack.withOpacity(.70)),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset('assets/icons/clock.png', height: 20,),
                                          const SizedBox(height: 5,),
                                          Text('${playListItem.contents?.length} ${playListItem.contents!.length > 1?'Videos': 'Video'}',
                                            style: setTextStyle(10, FontWeight.w400, Colors.white),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      '${playListItem.playlistName}',
                                      style: setTextStyle(12, FontWeight.w500),
                                      softWrap: true,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                    if(playListItem.contents!.isNotEmpty) {

                    } else {
                      return SizedBox.shrink();
                    }
                  }
                  else{
                    return Center(
                        child: Text(
                          'PlayList is Empty',
                          style: setTextStyle(15, FontWeight.w600),
                        )
                    );
                  }
                }
            ),
          ),
        )

    );
  }
}
