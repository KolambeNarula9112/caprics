import 'package:caprics/colors/colors.dart';
import 'package:caprics/stateManagementProviders/media/get_all_playlist_provider.dart';
import 'package:caprics/stateManagementProviders/profile/new_video_playlist_provider.dart';
import 'package:caprics/widgets/bottomSheets/media/create_new_playlist.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';


TextEditingController titleController = TextEditingController();

newPlayListBottomSheet(context) {
  return showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.white,
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, setState) {
        return Consumer<UpdateSaveListProvider>(
            builder: (context,value,child){
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  // Positioned(
                  //   top: -35,
                  //   right: 15,
                  //   child: InkWell(
                  //       onTap: () {
                  //         Navigator.pop(context);
                  //       },
                  //       child: const Icon(
                  //         Icons.close,
                  //         size: 35,
                  //         color: Colors.white,
                  //       )),
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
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
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        savePlayListBottomSheet(context);
                                      },
                                      icon: SvgPicture.asset(
                                        'assets/icons/backArrow.svg',
                                        height: 18,
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      'New Playlist',
                                      style: setTextStyle(18, FontWeight.w600),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.only(top: 10,bottom: 25,left: 15,right: 15),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child: TextFormField(
                                  controller: titleController,
                                  cursorColor: Colors.black,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Title';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              textFieldTitle(title:'Title')
                            ],
                          ),
                        ),
                        bottomSheetsButton(context, 'Apply', () {
                          value.setVideoPlaylist({'title': titleController.text, 'value': false});
                          titleController.clear();
                          Navigator.pop(context);
                          savePlayListBottomSheet(context);
                        }),
                      ],
                    ),
                  ),
                ],
              );
            });




      }));
}

savePlayListBottomSheet(context) {
  return showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.white,
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, setState) {
        return SizedBox();
      }));
}


