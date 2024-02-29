import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/stateManagementProviders/media/get_all_playlist_provider.dart';
import 'package:caprics/widgets/bottomSheets/media/create_new_playlist.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class AddToPlaylist extends StatefulWidget {
  const AddToPlaylist({super.key});

  @override
  State<AddToPlaylist> createState() => _AddToPlaylistState();
}

class _AddToPlaylistState extends State<AddToPlaylist> {
  PlayListModels? playListModels;
  List<Map<Playlist, bool>>? playLists;

  @override
  void initState() {
    super.initState();
    playListModels = Provider.of<GetAllPlaylistProvider>(context, listen: false).playListGetter;
    if(playListModels!=null) {
      for(var playlist in (playListModels?.playlist ?? [])) {
        playLists?.add({playlist: false});
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return SizedBox();
    // return Padding(
    //   padding: const EdgeInsets.only(bottom: 20),
    //   child: Column(
    //     mainAxisSize: MainAxisSize.min,
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       const SizedBox(height: 15),
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: [
    //           Flexible(
    //             child: Row(
    //               children: [
    //                 Padding(
    //                   padding: const EdgeInsets.only(left: 10),
    //                   child: IconButton(
    //                     onPressed: () {
    //                       Navigator.pop(context);
    //                     },
    //                     icon: SvgPicture.asset(
    //                       'assets/icons/backArrow.svg',
    //                       height: 18,
    //                     ),
    //                   ),
    //                 ),
    //                 Flexible(
    //                   child: Text(
    //                     'Save video to playlist',
    //                     style: setTextStyle(18, FontWeight.w600),
    //                     overflow: TextOverflow.ellipsis,
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //           Padding(
    //             padding: const EdgeInsets.only(left:30,right: 20.0),
    //             child: InkWell(
    //               onTap: (){
    //                 Navigator.pop(context);
    //                 showModalBottomSheet(
    //                   isScrollControlled: true,
    //                   backgroundColor: Colors.white,
    //                   context: context,
    //                   builder: (context) => CreateNewPlaylist(),
    //                 );
    //               },
    //               child: Text(
    //                 '+ New playlist',
    //                 style: setTextStyle(14, FontWeight.w400, appColorYellow),
    //               ),
    //             ),
    //           ),
    //         ],
    //       ),
    //       const Divider(),
    //       Padding(
    //         padding: const EdgeInsets.only(left: 15,right: 15,bottom: 10),
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             if(playLists !=null)
    //               for (int i = 0; i < playLists!.length; i++)
    //                 GestureDetector(
    //                   onTap: () {
    //                     playLists?[i].values.first = !playLists?[i].values.first;
    //                     setState((){});
    //                   },
    //                   child: Row(
    //                     children: [
    //                       Checkbox(
    //                           value: playlists.videoPlayList[i]['value'],
    //                           activeColor: appColorYellow,
    //                           shape: RoundedRectangleBorder(
    //                             borderRadius: BorderRadius.circular(5),
    //                           ),
    //                           materialTapTargetSize:
    //                           MaterialTapTargetSize.shrinkWrap,
    //                           visualDensity:
    //                           const VisualDensity(horizontal: -4.0),
    //                           onChanged: (val) {
    //                             setState(() {
    //                               playlists.videoPlayList[i]['value'] = val; //!value.videoPlayList[i]['value'];
    //                             });
    //                           }),
    //                       const SizedBox(width: 10,),
    //                       Text(
    //                         playlists.videoPlayList[i]['title'],
    //                         style: setTextStyle(17, FontWeight.w500),
    //                       )
    //                     ],
    //                   ),
    //                 )
    //           ],
    //         ),
    //       ),
    //       bottomSheetsButton(context, 'Apply', () { }),
    //     ],
    //   ),
    // );
  }
}
