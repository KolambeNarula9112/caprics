import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/services/media/playlists/update_playlist.dart';
import 'package:caprics/stateManagementProviders/media/get_all_playlist_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/bottomSheets/media/create_new_playlist.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class AddToPlaylist extends StatefulWidget {
  final String contentId;
  const AddToPlaylist({required this.contentId, super.key});

  @override
  State<AddToPlaylist> createState() => _AddToPlaylistState();
}

class _AddToPlaylistState extends State<AddToPlaylist> {
  PlayListModels? playListModels;
  List<Map<Playlist, bool>>? playLists;
  bool isDataFetched = false, applyTapped = false;

  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Consumer<GetAllPlaylistProvider>(
      builder: (context, value, child) {
        // playListModels = value.playListGetter;
        // if(playListModels!=null) {
        //   playLists = [];
        //   for(var playlist in (playListModels?.playlist ?? [])) {
        //     playLists?.add({playlist: false});
        //   }
        //   isDataFetched = true;
        // }
        playLists = value.playListsWithCheckGetter;
        isDataFetched = true;
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: isDataFetched
              ? SingleChildScrollView(
                  // physics: NeverScrollableScrollPhysics(),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: SvgPicture.asset(
                                      'assets/icons/backArrow.svg',
                                      height: 18,
                                    ),
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    'Save video to playlist',
                                    style: setTextStyle(18, FontWeight.w600),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(left: 30, right: 20.0),
                            child: InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.white,
                                  context: context,
                                  builder: (context) => const CreateNewPlaylist(),
                                );
                              },
                              child: Text(
                                '+ New playlist',
                                style: setTextStyle(
                                    14, FontWeight.w400, appColorYellow),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      Column(
                        children: (playLists ?? []).map((e) {
                          int i = playLists!.indexOf(e);
                          return playLists?[i].keys.first.userId == Constants.userIdValue
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  child: GestureDetector(
                                    onTap: () {
                                      playLists?[i][playLists![i].keys.first] = !playLists![i][playLists?[i].keys.first]!;
                                      setState(() {});
                                    },
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          value: playLists?[i].values.first,
                                          activeColor: appColorYellow,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                          visualDensity: const VisualDensity(horizontal: -4.0, vertical: -2.2),
                                          onChanged: (val) {
                                            setState(() {
                                              playLists?[i][playLists![i].keys.first] = val!;
                                            });
                                          },
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Text(
                                          playLists?[i]
                                                  .keys
                                                  .first
                                                  .playlistName ??
                                              'PlayListname',
                                          style:
                                              setTextStyle(17, FontWeight.w500),
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink();
                        }).toList(),
                      ),
                      const SizedBox(height: 10),
                      bottomSheetsButton(context, 'Apply', () async {
                        applyTapped = true;
                        setState(() {});
                        for (var playlist in (playLists ?? [])) {
                          if (playlist.values.first) {
                            await updateAddPlaylist(context, widget.contentId, playlist.keys.first.id);
                          }
                        }
                        Provider.of<GetAllPlaylistProvider>(context, listen: false).getPlaylists();
                        applyTapped = false;
                        setState(() {});
                        popScreen(context);
                      }, tapped: applyTapped),
                    ],
                  ),
                )
              : getCircularProgressIndicator(),
        );
      },
    );
  }
}
