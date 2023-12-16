import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/topic_screen_functions.dart';
import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/sub_topic.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import '../../../models/categoryModels/course.dart';
import '../courseCategory/sub_topic_details.dart';

class TopicScreen extends StatefulWidget {
  final CourseOverviewModel? courseOverview;
  final TopicModel topic;
  final CourseModel course;
  final String currentBranchId;
  const TopicScreen(
      {required this.courseOverview,
      required this.topic,
      required this.course,
      required this.currentBranchId,
      super.key});

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen> {
  late final CourseOverviewModel? courseOverview;
  late final TopicModel topic;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    courseOverview = widget.courseOverview;
    topic = widget.topic;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(context, topic.topicName,
                search: true, more: false)
          ],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Html(
                    data: topic.learningObjective,
                    // 'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.Lorem ipsum dolor sit amet consectetur.',
                    // style: setTextStyle(14, FontWeight.w400),
                  ),
                  if (topic.skills.isNotEmpty)
                    Column(
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text('Skills',
                                style: setTextStyle(16, FontWeight.w600)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Wrap(
                                    spacing: 8,
                                    children: topic.skills.map((skill) {
                                      final index = topic.skills.indexOf(skill);
                                      return Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          color: getSkillsBgColor(index),
                                        ),
                                        padding: const EdgeInsets.all(2),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                // color: getSkillsIconBgColor(index),
                                              ),
                                              height: 35,
                                              padding: const EdgeInsets.all(3),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                                child: Image.network(Constants
                                                        .capricsUploadsAPI +
                                                    (skill.fileName)),
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              skill.name,
                                              style: setTextStyle(
                                                  13, FontWeight.w500),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(width: 8),
                                          ],
                                        ),
                                      );
                                    }).toList()),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  if (topic.methodologies.isNotEmpty)
                    Column(
                      children: [
                        const SizedBox(
                          height: 12,
                        ),
                        Row(
                          children: [
                            Text('Methodology',
                                style: setTextStyle(16, FontWeight.w600)),
                            const SizedBox(
                                width: 8), // Add some spacing if needed
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Wrap(
                                  spacing: 8,
                                  children: topic.methodologies.map((method) {
                                    final index =
                                        topic.methodologies.indexOf(method);
                                    return Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: getMethodologyBgColor(index),
                                      ),
                                      padding: const EdgeInsets.all(2),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              // color: getSkillsIconBgColor(index),
                                            ),
                                            height: 35,
                                            padding: const EdgeInsets.all(3),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              child: Image.network(
                                                  Constants.capricsUploadsAPI +
                                                      (method.fileName)),
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            method.name,
                                            style: setTextStyle(
                                                13, FontWeight.w500),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(width: 8),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  const SizedBox(
                    height: 12,
                  ),

                  for (int ind = 0;
                      ind < ((courseOverview?.topicLevel?.length) ?? 0);
                      ind++)
                    if (courseOverview?.topicLevel?[ind].topicId?.id ==
                        topic.id)
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Related',
                              style: setTextStyle(16, FontWeight.w600)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Wrap(
                                  spacing: 8,
                                  children: courseOverview
                                          ?.topicLevel?[ind].categories
                                          ?.map((e) => Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  color: getColorFromHexString(
                                                      /*courseOverview.courseLevel![0]*/ e
                                                          .categoryId
                                                          ?.colorCode),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                      ),
                                                      height: 35,
                                                      padding:
                                                          const EdgeInsets.all(
                                                              3),
                                                      child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      100),
                                                          child: Image.network(
                                                              Constants
                                                                      .capricsUploadsAPI +
                                                                  (e.categoryId!
                                                                          .logo ??
                                                                      ''))),
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Flexible(
                                                      child: Text(
                                                        '${e.courses!.length} ${e.courses!.length > 1 ? e.categoryId!.courseAliasPlural : e.categoryId!.courseAliasPlural}',
                                                        style: setTextStyle(13,
                                                            FontWeight.w500),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                  ],
                                                ),
                                              ))
                                          .toList() ??
                                      []),
                            ),
                          ),
                        ],
                      ),
                  // const SizedBox(height: 12,),
                  Column(
                      children: topic.subTopics
                          .map((subtopic) => GestureDetector(
                                onTap: () {
                                  nextScreen(
                                      context,
                                      SubTopicDetails(
                                          widget.course,
                                          topic.topicName,
                                          widget.course.subjectId.colorCode,
                                          subtopic,
                                          widget.currentBranchId));
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: const Color.fromRGBO(
                                                45, 45, 69, 0.1))),
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              subtopic.name,
                                              style: setTextStyle(
                                                  16, FontWeight.w600),
                                            ),
                                            const Row(
                                              children: [
                                                Icon(
                                                  Icons.remove_red_eye,
                                                  size: 20,
                                                ),
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                Icon(
                                                  Icons.check_circle,
                                                  color: Colors.green,
                                                  size: 18,
                                                ),
                                                // Icon(Icons.keyboard_arrow_right_rounded, size: 32,),
                                              ],
                                            )
                                          ],
                                        ),
                                        if (subtopic.description.isNotEmpty)
                                          Text(
                                            subtopic.description,
                                            style: setTextStyle(
                                                13, FontWeight.w100),
                                            softWrap: true,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        const SizedBox(
                                          height: 15,
                                        ),
                                        for (int i = 0;
                                            i <
                                                ((courseOverview?.subtopicLevel
                                                        ?.length) ??
                                                    0);
                                            i++)
                                          if (courseOverview?.subtopicLevel?[i]
                                                  .subTopicId?.id ==
                                              subtopic.id)
                                            SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Wrap(
                                                  spacing: 8,
                                                  children:
                                                      courseOverview
                                                              ?.subtopicLevel?[
                                                                  i]
                                                              .categories
                                                              ?.map(
                                                                  (e) =>
                                                                      Container(
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          borderRadius:
                                                                              BorderRadius.circular(20),
                                                                          color: getColorFromHexString(/*courseOverview.courseLevel![0]*/ e
                                                                              .categoryId
                                                                              ?.colorCode),
                                                                        ),
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children: [
                                                                            Container(
                                                                              decoration: const BoxDecoration(
                                                                                shape: BoxShape.circle,
                                                                              ),
                                                                              height: 35,
                                                                              padding: const EdgeInsets.all(3),
                                                                              child: ClipRRect(borderRadius: BorderRadius.circular(100), child: Image.network(Constants.capricsUploadsAPI + (e.categoryId!.logo ?? ''))),
                                                                            ),
                                                                            const SizedBox(width: 4),
                                                                            Flexible(
                                                                              child: Text(
                                                                                '${e.courses!.length} ${e.courses!.length > 1 ? e.categoryId!.courseAliasPlural : e.categoryId!.courseAliasSingular}',
                                                                                style: setTextStyle(13, FontWeight.w500),
                                                                                overflow: TextOverflow.ellipsis,
                                                                              ),
                                                                            ),
                                                                            const SizedBox(width: 8),
                                                                          ],
                                                                        ),
                                                                      ))
                                                              .toList() ??
                                                          []),
                                            ),
                                        // Row(
                                        //   mainAxisAlignment:
                                        //       MainAxisAlignment.spaceBetween,
                                        //   children: [
                                        //     Container(
                                        //       decoration: BoxDecoration(
                                        //         borderRadius:
                                        //             BorderRadius.circular(20),
                                        //         color: appColorLightRed,
                                        //         // backgroundBlendMode: BlendMode.color
                                        //       ),
                                        //       padding: const EdgeInsets.all(2),
                                        //       child: Row(
                                        //         mainAxisSize: MainAxisSize.min,
                                        //         children: [
                                        //           Container(
                                        //             decoration:
                                        //                 const BoxDecoration(
                                        //               shape: BoxShape.circle,
                                        //               color: Color.fromRGBO(
                                        //                   255, 226, 226, 1),
                                        //             ),
                                        //             height: 35,
                                        //             padding:
                                        //                 const EdgeInsets.all(5),
                                        //             child: Image.asset(
                                        //                 'assets/icons/learningsCount.png'),
                                        //           ),
                                        //           const SizedBox(
                                        //             width: 4,
                                        //           ),
                                        //           Text(
                                        //             '3 Learnings',
                                        //             style: setTextStyle(
                                        //                 13, FontWeight.w500),
                                        //             overflow:
                                        //                 TextOverflow.ellipsis,
                                        //           ),
                                        //           const SizedBox(
                                        //             width: 4,
                                        //           ),
                                        //         ],
                                        //       ),
                                        //     ),
                                        //     const SizedBox(
                                        //       width: 5,
                                        //     ),
                                        //     Flexible(
                                        //       child: Container(
                                        //         decoration: BoxDecoration(
                                        //           borderRadius:
                                        //               BorderRadius.circular(20),
                                        //           color: const Color.fromRGBO(
                                        //               211, 237, 255, 1),
                                        //         ),
                                        //         padding:
                                        //             const EdgeInsets.all(2),
                                        //         child: Row(
                                        //           mainAxisSize:
                                        //               MainAxisSize.min,
                                        //           children: [
                                        //             Container(
                                        //               decoration:
                                        //                   const BoxDecoration(
                                        //                 shape: BoxShape.circle,
                                        //                 color: Color.fromRGBO(
                                        //                     181, 223, 253, 1),
                                        //               ),
                                        //               height: 35,
                                        //               padding:
                                        //                   const EdgeInsets.all(
                                        //                       5),
                                        //               child: Image.asset(
                                        //                   'assets/icons/topicCount.png'),
                                        //             ),
                                        //             const SizedBox(
                                        //               width: 4,
                                        //             ),
                                        //             Flexible(
                                        //               child: Text(
                                        //                 '1 Topic',
                                        //                 style: setTextStyle(13,
                                        //                     FontWeight.w500),
                                        //                 overflow: TextOverflow
                                        //                     .ellipsis,
                                        //               ),
                                        //             ),
                                        //             const SizedBox(
                                        //               width: 4,
                                        //             ),
                                        //           ],
                                        //         ),
                                        //       ),
                                        //     ),
                                        //     const SizedBox(
                                        //       width: 5,
                                        //     ),
                                        //     Flexible(
                                        //       child: Container(
                                        //         decoration: BoxDecoration(
                                        //           borderRadius:
                                        //               BorderRadius.circular(20),
                                        //           color: const Color.fromRGBO(
                                        //               169, 251, 218, 1),
                                        //         ),
                                        //         padding:
                                        //             const EdgeInsets.all(2),
                                        //         child: Row(
                                        //           mainAxisSize:
                                        //               MainAxisSize.min,
                                        //           children: [
                                        //             Container(
                                        //               decoration:
                                        //                   const BoxDecoration(
                                        //                 shape: BoxShape.circle,
                                        //                 color: Color.fromRGBO(
                                        //                     206, 249, 219, 1),
                                        //               ),
                                        //               height: 35,
                                        //               padding:
                                        //                   const EdgeInsets.all(
                                        //                       5),
                                        //               child: Image.asset(
                                        //                   'assets/icons/courseCount.png'),
                                        //             ),
                                        //             const SizedBox(
                                        //               width: 4,
                                        //             ),
                                        //             Flexible(
                                        //                 child: Text(
                                        //               '2 Course',
                                        //               style: setTextStyle(
                                        //                   13, FontWeight.w500),
                                        //               overflow:
                                        //                   TextOverflow.ellipsis,
                                        //             )),
                                        //             const SizedBox(
                                        //               width: 4,
                                        //             ),
                                        //           ],
                                        //         ),
                                        //       ),
                                        //     ),
                                        //   ],
                                        // )
                                      ],
                                    ),
                                  ),
                                ),
                              ))
                          .toList())
                  // for(int i=0; i<7; i++)
                  // ,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
