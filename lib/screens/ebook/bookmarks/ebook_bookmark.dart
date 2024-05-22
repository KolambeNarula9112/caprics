import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/ebook/ebook_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

import 'bookmark_details.dart';

class EbookBookMark extends StatefulWidget {
  const EbookBookMark({super.key});

  @override
  State<EbookBookMark> createState() => _EbookBookMarkState();
}

class _EbookBookMarkState extends State<EbookBookMark> {

  List continueReading = [
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/ninga.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/monster.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/ninga.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/monster.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/continue_book.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/ninga.png",
      'dec': "Ruskin Bond",
    },
    {
      'tittle': "Lorem ipsum dolor sit ",
      'image': "assets/images/monster.png",
      'dec': "Ruskin Bond",
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Bookmark', back: true, search: true, searchFunction: searchFunctions, more: true, moreFunction: moreFunction ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              children: [
                GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    itemCount: continueReading.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 8,
                        childAspectRatio: .8
                    ),
                    itemBuilder: (context, index) {
                      final continueListItem = continueReading[index];
                      return GestureDetector(
                        onTap: () {
                         nextScreen(context, BookmarkDetails(title: continueListItem['tittle'],));
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(0.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.asset(
                                        continueListItem['image'],
                                        fit: BoxFit.cover,
                                      ),

                                    ),
                                  ),
                                ],
                              ),
                            ),
                            vGap(5),
                            Text(continueListItem['tittle'],style: setTextStyle(10, FontWeight.w500,),overflow: TextOverflow.ellipsis,),
                            vGap(2),
                            Text(continueListItem['dec'],style: setTextStyle(8, FontWeight.w600,appColorYellow),),
                            // Padding(
                            //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            //     child: Column(
                            //         crossAxisAlignment:
                            //         CrossAxisAlignment.start,
                            //         children: [
                            //           Row(
                            //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //             children: [
                            //               Flexible(child: Text(courses[index].name, maxLines: 2, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
                            //               if(!Constants.prod)
                            //                 DownloadButton(
                            //                     courseId: courses[index].id,
                            //                     gradeName: getGradeName(courses[index].gradeId.id),
                            //                     subjectName: getSchoolAdminSubjectName(courses[index].subjectId.id),
                            //                     subjectColorCode: courses[index].subjectId.colorCode,
                            //                     courseCategory: getCourseCategoryObject(courses[index].courseCategoryId),
                            //                     topicDurationAliases: getTopicAliases(courses[index].courseCategoryId)
                            //                 )
                            //             ],
                            //           ),
                            //           const SizedBox(height: 5),
                            //           Container(
                            //             decoration: BoxDecoration(
                            //                 borderRadius: BorderRadius.circular(26),
                            //                 color: getColorFromHexString(courses[index].subjectId.colorCode)
                            //             ),
                            //             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            //             child: Text(getSchoolAdminSubjectName(courses[index].subjectId.id), style: setTextStyle(10, FontWeight.w500),),
                            //           ),
                            //           const SizedBox(height: 10,),
                            //           Row(
                            //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //             crossAxisAlignment: CrossAxisAlignment.start,
                            //             children: [
                            //               courses[index].durationValue > 0?
                            //               Row(
                            //                 children: [
                            //                   SvgPicture.asset('assets/icons/duration.svg', height: 18,),
                            //                   const SizedBox(width: 5,),
                            //                   Text('${courses[index].durationValue} ${courses[index].durationUnit}', style: setTextStyle(12, FontWeight.w400)),
                            //                 ],
                            //               ):
                            //               const SizedBox(),
                            //               getCircularPercentIndicatorWidget(progress[0]/(progress[1]==0?1:progress[1]), '${(progress[0]/(progress[1]==0?1:progress[1])*100).toInt()}%'),
                            //             ],
                            //           ),
                            //         ]
                            //     )
                            // ),
                          ],
                        ),
                      );
                    }
                ),

              ],
            ),
          ),
        ),
      ),

    );
  }
  moreFunction(){

  }
  searchFunctions(){

  }
}
