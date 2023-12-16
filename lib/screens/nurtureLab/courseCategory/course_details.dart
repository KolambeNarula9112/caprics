import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/topic_screen_functions.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/screens/nurtureLab/courseCategory/sub_topic_details.dart';
import 'package:caprics/widgets/bottomSheets/knowledge.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../models/categoryModels/course.dart';
import '../../../models/categoryModels/course_category.dart';
import '../../../models/course_details_model.dart';
import '../../../services/nurtureLab/get_course_details.dart';
import '../../../utility/constants.dart';

class CourseDetails extends StatefulWidget {
  final CourseCategoryModel currentcategory;
  final Widget categoryWidget;
  final CourseModel course;
  final String currentBranchId;
  const CourseDetails(this.course, this.categoryWidget, this.currentcategory,
      this.currentBranchId,
      {super.key});

  @override
  State<CourseDetails> createState() => _CourseDetailsState();
}

class _CourseDetailsState extends State<CourseDetails> {
  List<ExpandableController> expandableControllerList = [];
  late final CourseDetailsModel courseDets;
  bool courseFetched = false;

  @override
  initState() {
    super.initState();
    getCourseDetails(context, widget.course.id).then((course) {
      courseDets = course;
      for (int i = 0; i < course.topics.length; i++) {
        // debugPrint('topic length: ${course.topics.length} // current $i');
        expandableControllerList.add(ExpandableController());
      }
      courseFetched = true;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              automaticallyImplyLeading: false,
              floating: true,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.white,
              systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarColor: Colors.white,
                  statusBarIconBrightness: Brightness.dark),
              leading: Padding(
                padding: const EdgeInsets.all(0),
                child: IconButton(
                  onPressed: () {
                    if (Navigator.of(context).canPop()) {
                      Navigator.pop(context);
                    } else {
                      nextScreenReplacement(
                          context,
                          const LandingScreen(
                            landingIndex: 0,
                          ));
                    }
                  },
                  icon: SvgPicture.asset(
                    'assets/icons/backArrow.svg',
                    height: 18,
                  ),
                ),
              ),
              titleSpacing: 0,
              title: Row(
                children: [
                  Expanded(
                      flex: 3,
                      child: Text(
                        widget.course.name,
                        style: setTextStyle(19.0, FontWeight.w600),
                      )),
                  const Expanded(child: SizedBox()),
                ],
              ),
              actions: [
                IconButton(
                  visualDensity: const VisualDensity(horizontal: -4.0),
                  onPressed: () {},
                  icon: const Icon(
                    Icons.check_circle,
                    size: 20,
                  ),
                ),
                IconButton(
                  visualDensity: const VisualDensity(horizontal: -4.0),
                  onPressed: () {},
                  icon: const Text(
                    'Skip',
                    style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Poppins'),
                  ),
                ),
                const SizedBox(
                  width: 10,
                )
              ],
            )
          ],
          body: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  height: 280,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Image.network(
                          Constants.capricsUploadsAPI + widget.course.fileName,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: appColorYellow),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 2),
                            child: Text(
                              widget.course.gradeId.name,
                              style: setTextStyle(10, FontWeight.w500),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                          bottom: 10, left: 10, child: widget.categoryWidget
                          // Container(
                          //   decoration: BoxDecoration(
                          //       borderRadius: BorderRadius.circular(40),
                          //       color: const Color.fromRGBO(255, 231, 247, 1)),
                          //   child: Row(
                          //     children: [
                          //       Container(
                          //         decoration: const BoxDecoration(
                          //             shape: BoxShape.circle,
                          //             color: Color.fromRGBO(255, 211, 241, 1)),
                          //         height: 25,
                          //         padding: const EdgeInsets.all(5),
                          //         child: Image.asset(
                          //           'assets/icons/category1.png',
                          //           fit: BoxFit.fill,
                          //         ),
                          //       ),
                          //       const SizedBox(
                          //         width: 3,
                          //       ),
                          //       Text(
                          //         'Category 1',
                          //         style: setTextStyle(10, FontWeight.w500),
                          //       ),
                          //       const SizedBox(
                          //         width: 5,
                          //       )
                          //     ],
                          //   ),
                          // ),
                          ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Course Outcome',
                            style: setTextStyle(18, FontWeight.w600),
                          ),
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(26),
                                    color: getColorFromHexString(widget
                                        .course
                                        .subjectId
                                        .colorCode) //const Color.fromRGBO(141, 205, 251, 1)
                                    ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                child: Text(
                                  widget.course.subjectId.name,
                                  style: setTextStyle(10, FontWeight.w500),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Row(
                                children: [
                                  const SizedBox(width: 5),
                                  const Icon(
                                    Icons.access_time_rounded,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    '${widget.course.durationValue} ${widget.course.durationUnit}',
                                    style: setTextStyle(14, FontWeight.w400),
                                  ),
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Html(
                          data: widget.course.outcome,
                        ),
                      )
                    ],
                  ),
                ),
                const Divider(),
                if (courseFetched)
                  ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: courseDets.topics.length,
                      itemBuilder: (context, i) {
                        return Padding(
                          padding: const EdgeInsets.only(
                              top: 20, bottom: 10, left: 20, right: 20),
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      offset: const Offset(0, 1),
                                      blurRadius: 4,
                                      spreadRadius: 0.5)
                                ]),
                            child: ExpandablePanel(
                                controller: expandableControllerList[i]
                                  ..addListener(() {
                                    setState(() {});
                                  }),
                                theme: const ExpandableThemeData(
                                    hasIcon: false,
                                    useInkWell: false,
                                    animationDuration:
                                        Duration(milliseconds: 200)),
                                header: Container(
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        expandableControllerList[i].expanded
                                            ? const BorderRadius.only(
                                                topLeft: Radius.circular(10),
                                                topRight: Radius.circular(10))
                                            : BorderRadius.circular(10),
                                    color: appColorCream,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 15,
                                        right: 15,
                                        top: 10,
                                        bottom: 20),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              expandableControllerList[i]
                                                      .expanded
                                                  ? const Icon(
                                                      Icons
                                                          .keyboard_arrow_up_rounded,
                                                    )
                                                  : const Icon(
                                                      Icons
                                                          .keyboard_arrow_down_rounded,
                                                    ),
                                              const SizedBox(width: 8),
                                              Flexible(
                                                child: Text(
                                                  courseDets
                                                      .topics[i].topicName,
                                                  style: setTextStyle(
                                                      16, FontWeight.w600),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Text(
                                              '${courseDets.topics[i].subTopics.length} ${courseDets.topics[i].subTopics.length > 1 ? widget.currentcategory.subTopicAliasPlural : widget.currentcategory.subTopicAliasSingular}',
                                              style: setTextStyle(
                                                  14, FontWeight.w400),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                collapsed: Container(),
                                expanded: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 15, horizontal: 12),
                                  child: Column(
                                    children: [
                                      if (courseDets.topics[i].learningObjective
                                          .isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          child: Html(
                                            data: courseDets
                                                .topics[i].learningObjective,
                                            style: {
                                              "body": Style(
                                                  fontSize: FontSize(12),
                                                  fontWeight: FontWeight.w100,
                                                  fontFamily: 'Poppins'),
                                            },
                                            // textAlign: TextAlign.justify,
                                            // style: setTextStyle(
                                            //     12,
                                            //     FontWeight.w500,
                                            //     const Color.fromRGBO(
                                            //         21, 22, 23, 0.5)
                                            // ),
                                          ),
                                        ),
                                      const SizedBox(height: 12),
                                      if (courseDets
                                          .topics[i].skills.isNotEmpty)
                                        Row(
                                          children: [
                                            Text(
                                              'Skills',
                                              style: setTextStyle(
                                                  14, FontWeight.w600),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Wrap(
                                                  spacing: 0,
                                                  children: courseDets
                                                      .topics[i].skills
                                                      .map((skill) {
                                                    final index = courseDets
                                                        .topics[i].skills
                                                        .indexOf(skill);
                                                    return Tooltip(
                                                      message: skill.name,
                                                      triggerMode:
                                                          TooltipTriggerMode
                                                              .tap,
                                                      child: Container(
                                                        height: 40,
                                                        padding:
                                                            const EdgeInsets
                                                                .all(5),
                                                        child: Image.network(
                                                            Constants
                                                                    .capricsUploadsAPI +
                                                                skill.fileName,
                                                            fit: BoxFit.fill),
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      const SizedBox(height: 10),
                                      if (courseDets
                                          .topics[i].methodologies.isNotEmpty)
                                        Row(
                                          children: [
                                            Text('Methodology',
                                                style: setTextStyle(
                                                    14, FontWeight.w600)),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Wrap(
                                                  spacing: 0,
                                                  children: courseDets
                                                      .topics[i].methodologies
                                                      .map((method) {
                                                    final index = courseDets
                                                        .topics[i].methodologies
                                                        .indexOf(method);
                                                    return Tooltip(
                                                      message: method.name,
                                                      triggerMode:
                                                          TooltipTriggerMode
                                                              .tap,
                                                      child: Container(
                                                        height: 40,
                                                        padding:
                                                            const EdgeInsets
                                                                .all(5),
                                                        child: Image.network(
                                                          Constants
                                                                  .capricsUploadsAPI +
                                                              method.fileName,
                                                        ),
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      const SizedBox(height: 12),
                                      for (int j = 0;
                                          j <
                                              courseDets
                                                  .topics[i].subTopics.length;
                                          j++)
                                        Column(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                nextScreen(
                                                    context,
                                                    SubTopicDetails(
                                                        widget.course,
                                                        courseDets.topics[i]
                                                            .topicName,
                                                        widget.course.subjectId
                                                            .colorCode,
                                                        courseDets.topics[i]
                                                            .subTopics[j],
                                                        widget
                                                            .currentBranchId));
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    border: Border.all(
                                                        color: const Color
                                                                .fromRGBO(
                                                            45, 45, 69, 0.1))),
                                                padding:
                                                    const EdgeInsets.all(10),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          courseDets
                                                              .topics[i]
                                                              .subTopics[j]
                                                              .name,
                                                          style: setTextStyle(
                                                              16,
                                                              FontWeight.w500),
                                                        ),
                                                        const Row(
                                                          children: [
                                                            ImageIcon(
                                                              AssetImage(
                                                                  'assets/icons/link.png'),
                                                              size: 15,
                                                            ),
                                                            SizedBox(width: 8),
                                                            Icon(
                                                              Icons
                                                                  .remove_red_eye,
                                                              size: 18,
                                                            ),
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                    Text(
                                                      courseDets
                                                          .topics[i]
                                                          .subTopics[j]
                                                          .description,
                                                      style: setTextStyle(
                                                          13, FontWeight.w400),
                                                      softWrap: true,
                                                      maxLines: 4,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 10,
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                )),
                          ),
                        );
                      }),
                if (courseFetched && widget.course.knowledgeGained.isNotEmpty)
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    child: GestureDetector(
                      onTap: () {
                        showKnowledgeBottomSheet(
                            context, widget.course.knowledgeGained);
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: appColorYellow.withOpacity(0.2)),
                          padding: const EdgeInsets.all(10),
                          child: ImageIcon(
                            const AssetImage('assets/icons/knowledge.png'),
                            color: appColorYellow,
                            size: 40,
                          )),
                    ),
                  ),
                const SizedBox(
                  height: 10,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
