import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/custom_popup_menu_item.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class BookmarkDetails extends StatefulWidget {
  final String title;
  const BookmarkDetails({super.key,required this.title});

  @override
  State<BookmarkDetails> createState() => _BookmarkDetailsState();
}

class _BookmarkDetailsState extends State<BookmarkDetails> {
  List continueReading = [
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut kjkum ut......",
      'topicName': "Rhymes Book-B",
      'pageNo': "Page 2",
    },
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut rutrum ut......",
      'topicName': "Rhymes Book-B",
      'pageNo': "Page 4",
    },
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut rutrkjkjkjkjkjkjkum ut......",
      'topicName': "Rhymes Book-B",
      'pageNo': "Page 2",
    },
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut rutrum ut......",
      'topicName': "Rhymes Book-B",
      'pageNo': "Page 4",
    },

  ];
  List moreItemList = ['Delete Bookmark', 'Copy', ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Bookmark', back: true,),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title,style: setTextStyle(16, FontWeight.w500),),
                vGap(10),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: continueReading.length,
                  // itemExtent: 10,
                  itemBuilder: (context, index) {
                    final contentItem = continueReading[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                             Image.asset('assets/sideBarIcons/selected_bookmark.png',height: 20,color: appColorBlack,),
                              hGap(8),
                              Text(contentItem['pageNo'],style: setTextStyle(10, FontWeight.w400),),
                              hGap(5),
                              Container(
                                height: 6,
                                width: 6,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: appColorBlack.withOpacity(.50)
                                ),
                              ),
                              hGap(5),
                              Text('Bookmark',style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                              const Spacer(),
                              PopupMenuButton(
                                surfaceTintColor: appColorBlack,
                                offset: const Offset(-10,0),
                                enableFeedback: false,
                                // padding: const EdgeInsets.only(left: 10),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5)
                                ),
                                position: PopupMenuPosition.under,
                                itemBuilder: (context) {
                                  return moreItemList.map((e) {
                                    int index = moreItemList.indexOf(e);
                                    onDelete() {
                                     // deleteSubtopic(context, widget.topicId, currentSubtopic.id);
                                      Navigator.pop(context);
                                    }

                                    onEdit() {
                                      // Navigator.pop(context);
                                     // nextScreenReplacement(context, AddOrUpdateSubtopic(widget.newCourse, widget.topicId, subtopicId: currentSubtopic.id, isPatch: true,));
                                    }

                                    onViewContent() {
                                      Navigator.pop(context);
                                    //  nextScreen(context, AddTabs(subtopicId: currentSubtopic.id, subtopicName: currentSubtopic.name,));
                                    }

                                    return CustomPopupMenuItem(
                                      e,
                                      onTap: e == 'Delete'? onDelete: (e == 'Edit'? onEdit: onViewContent),
                                      index: index,
                                      length: moreItemList.length,
                                    );
                                  }).toList();
                                },
                                onSelected: (val) {
                                  showSnackbar(context, 'selected item: $val');
                                  debugPrint('hhhh');
                                },
                              ),
                              // IconButton(
                              //     padding: EdgeInsets.zero,
                              //     constraints: const BoxConstraints(), // override default min size of 48px
                              //     style: const ButtonStyle(
                              //       tapTargetSize: MaterialTapTargetSize.shrinkWrap, // the '2023' part
                              //     ),
                              //     visualDensity: const VisualDensity(
                              //       horizontal: -4.0,
                              //     ),
                              //     onPressed: (){
                              //
                              //     },
                              //     icon: const Icon(
                              //       Icons.more_vert_rounded,
                              //       size: 22,
                              //     )),
                            ],
                          ),
                          vGap(10),
                          Text(contentItem['tittle'],style: setTextStyle(16, FontWeight.w400),maxLines: 3,),

                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),

    );
  }
}