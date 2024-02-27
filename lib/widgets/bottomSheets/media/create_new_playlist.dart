import 'package:caprics/services/mediaService/create_playlists.dart';
import 'package:caprics/stateManagementProviders/profile/new_video_playlist_provider.dart';
import 'package:caprics/widgets/bottomSheets/media/newplay_listbottom_sheet.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class CreateNewPlaylist extends StatefulWidget {
  const CreateNewPlaylist({super.key});

  @override
  State<CreateNewPlaylist> createState() => _CreateNewPlaylistState();
}

class _CreateNewPlaylistState extends State<CreateNewPlaylist> {
  TextEditingController titleController = TextEditingController();
  final List<String> visibility = [
    'Private',
    'Public',
  ];
  String? visibilitySelectedStateValue;

  @override
  Widget build(BuildContext context) {
    return Consumer<UpdateSaveListProvider>(
        builder: (context,value,child){
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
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
                                      // savePlayListBottomSheet(context);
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
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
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
                              ),
                            ),
                            textFieldTitle(title:'Title')
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                                decoration: containerBorder(),
                                child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: DropdownButton2(
                                    underline: Container(),
                                    isExpanded: true,
                                    items: visibility.map(( item) =>
                                        DropdownMenuItem(
                                          value: item,
                                          child: Text(
                                            item, style: setTextStyle(14, FontWeight.w500),
                                          ),
                                        ))
                                        .toList(),
                                    hint: const Text('----'),
                                    value: visibilitySelectedStateValue,
                                    onChanged: (value) {
                                      setState(() {
                                        visibilitySelectedStateValue = value;
                                      });
                                      print('selected@ ${visibilitySelectedStateValue}');
                                    },
                                    buttonStyleData: const ButtonStyleData(
                                      padding: EdgeInsets.only(left: 0, right: 0),
                                      elevation: 2,
                                    ),
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(Icons.keyboard_arrow_down,),
                                      iconSize: 25,
                                      iconEnabledColor: Colors.black,
                                      iconDisabledColor: Colors.grey,
                                    ),
                                    dropdownStyleData: DropdownStyleData(
                                      padding: const EdgeInsets.only(left: 0, right: 0,),
                                      maxHeight: 200,
                                      decoration: const BoxDecoration(color: Colors.grey,),
                                      scrollbarTheme: ScrollbarThemeData(
                                        radius: const Radius.circular(40),
                                        thickness: MaterialStateProperty.all<double>(6),
                                        thumbVisibility: MaterialStateProperty.all<bool>(true),
                                      ),
                                    ),
                                    menuItemStyleData:
                                    const MenuItemStyleData(height: 40, padding: EdgeInsets.only(left: 14, right: 14),
                                    ),
                                  ),
                                )
                            ),
                            textFieldTitle(title:'Visibility')
                          ],
                        ),
                      ),
                      bottomSheetsButton(context, 'Apply', () {
                        if(titleController.text.isEmpty || visibilitySelectedStateValue == null) {

                        } else {
                          createPlayList(context, titleController.text, visibilitySelectedStateValue);
                          popScreen(context);
                        }
                        // value.setVideoPlaylist({'title': titleController.text, 'value': false});
                        // titleController.clear();
                        // Navigator.pop(context);
                        // savePlayListBottomSheet(context);

                      }),
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
}
