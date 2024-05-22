import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/ebook/ebook_dictionary.dart';
import 'package:caprics/screens/ebook/ebook_reader.dart';
import 'package:caprics/screens/ebook/ebook_reading_log.dart';
import 'package:caprics/screens/ebook/highlights/ebook_high_light.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import '../screens/ebook/bookmarks/ebook_bookmark.dart';

class CommonDrawer extends StatefulWidget {
  const CommonDrawer({super.key});

  @override
  State<CommonDrawer> createState() => _CommonDrawerState();
}

class _CommonDrawerState extends State<CommonDrawer> {

  final List drawerItem = [
    {'item_name': "Bookmark", 'image': "assets/sideBarIcons/bookmark.png"},
    {'item_name': "Highlights", 'image': "assets/sideBarIcons/highlight.png"},
    {'item_name': "Dictionary", 'image': "assets/sideBarIcons/dictionary.png"},
    {'item_name': "Language Support", 'image': "assets/sideBarIcons/language.png"},
    {'item_name': "Downloads", 'image': "assets/sideBarIcons/language.png"},
    {'item_name': "Reading Log", 'image': "assets/sideBarIcons/reading_log.png"},
    {'item_name': "Settings", 'image': "assets/sideBarIcons/settings.png"},
    {'item_name': "Offline Sync", 'image': "assets/sideBarIcons/bookmark.png"},
  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Drawer(
      backgroundColor: Colors.white,
      surfaceTintColor: appColorBlack,
      shape: Border.all(
          color: Colors.white,
          strokeAlign: BorderSide.strokeAlignOutside
      ),
      child: SafeArea(
        child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: drawerItem.length,
            itemBuilder: (context, index) {
              final item = drawerItem[index];
              return InkWell(
                onTap: () {
                  switch (index) {
                    case 0:
                      nextScreen(context,const EbookBookMark());
                      break;
                    case 1:
                      nextScreen(context,const EbookHighLights());
                      break;
                    case 2:
                      nextScreen(context,const EbookDictionary());
                      break;
                    case 3:
                      nextScreen(context,const EbookReader());
                      break;
                    case 4:

                      break;
                    case 5:
                      nextScreen(context,const EbookReadingLog());
                      break;
                    case 6:

                      break;
                    case 7:

                      break;
                  }
                },
                child: SizedBox(
                    height: 60,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, right: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                item['image'],
                                height: 22,
                              ),
                              const SizedBox(width: 30,),
                              Text(item['item_name'],
                                style: setTextStyle(16, FontWeight.w500),),
                            ],
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: appColorBlack,
                            size: 30,
                          )
                        ],
                      ),
                    )),
              );
            }),
      ),
    );
  }
}
