import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/ebook/ebook_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

import 'highlights_book_details.dart';

class EbookHighLights extends StatefulWidget {
  const EbookHighLights({super.key});

  @override
  State<EbookHighLights> createState() => _EbookHighLightsState();
}

class _EbookHighLightsState extends State<EbookHighLights> {

  List continueReading = [
    {
      'tittle': "Rhymes Book-B",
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
      appBar: getBackButtonAppBar(context, 'Highlights', back: true, search: true, searchFunction: searchFunctions, more: true, moreFunction: moreFunction ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              children: [
                vGap(10),
                SizedBox(
                  height: 200,
                  child: GridView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: continueReading.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 8,
                          childAspectRatio: 1.2
                      ),
                      itemBuilder: (context, index) {
                        final continueListItem = continueReading[index];
                        return GestureDetector(
                          onTap: () {
                           nextScreen(context, HighLightDetails(title: continueListItem['tittle'],));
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
                ),
                vGap(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your Class Book',
                      style: setTextStyle(18, FontWeight.w600),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'View all',
                        style: setTextStyle(13, FontWeight.w500),
                      ),
                    ),
                  ],
                ),
                vGap(10),
                SizedBox(
                  height: 200,
                  child: GridView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: continueReading.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 8,
                          childAspectRatio: 1.2
                      ),
                      itemBuilder: (context, index) {
                        final continueListItem = continueReading[index];
                        return GestureDetector(
                          onTap: () {
                            //nextScreen(context,EbookDetails(imagePath: continueListItem['image'],));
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
                                        child:  Image.asset(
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
                ),
                vGap(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Category 1',
                      style: setTextStyle(18, FontWeight.w600),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'View all',
                        style: setTextStyle(13, FontWeight.w500),
                      ),
                    ),
                  ],
                ),
                vGap(10),
                SizedBox(
                  height: 200,
                  child: GridView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: continueReading.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 8,
                          childAspectRatio: 1.2
                      ),
                      itemBuilder: (context, index) {
                        final continueListItem = continueReading[index];
                        return GestureDetector(
                          onTap: () {
                           // nextScreen(context, EbookDetails(imagePath: continueListItem['image'],));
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
                                        child:  Image.asset(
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
                )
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