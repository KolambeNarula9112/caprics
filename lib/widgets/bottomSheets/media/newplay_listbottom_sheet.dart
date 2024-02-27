import 'package:caprics/colors/colors.dart';
import 'package:caprics/stateManagementProviders/profile/new_video_playlist_provider.dart';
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
        return Consumer<UpdateSaveListProvider>(
            builder: (context,value,child){
              return  Stack(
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
                              padding: const EdgeInsets.only(left:30,right: 20.0),
                              child: InkWell(
                                onTap: (){
                                  Navigator.pop(context);
                                  newPlayListBottomSheet(context);
                                },
                                child: Text(
                                  '+ New playlist',
                                  style: setTextStyle(14, FontWeight.w400,appColorYellow),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.only(left: 15,right: 15,bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (int i = 0; i < value.videoPlayList.length; i++)
                                GestureDetector(
                                  onTap: () {
                                    value.videoPlayList[i]['value'] = !value.videoPlayList[i]['value'];
                                    setState((){});
                                  },
                                  child: Row(
                                    children: [
                                      Checkbox(
                                          value: value.videoPlayList[i]['value'],
                                          activeColor: appColorYellow,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                          visualDensity:
                                          const VisualDensity(horizontal: -4.0),
                                          onChanged: (val) {
                                            setState(() {
                                              value.videoPlayList[i]['value'] = val; //!value.videoPlayList[i]['value'];
                                            });
                                          }),
                                      const SizedBox(width: 10,),
                                      Text(
                                        value.videoPlayList[i]['title'],
                                        style: setTextStyle(17, FontWeight.w500),
                                      )
                                    ],
                                  ),
                                )
                            ],
                          ),
                        ),
                        bottomSheetsButton(context, 'Apply', () { }),
                      ],
                    ),
                  ),
                ],
              ); });

      }));
}


