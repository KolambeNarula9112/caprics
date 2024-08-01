import 'dart:io';
import 'package:caprics/screens/download/course/download_subtopic_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:expandable/expandable.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html_unescape/html_unescape.dart';

class DownloadedCourseDetails extends StatefulWidget {
  final DownloadedCourse downloadedCourse;
  const DownloadedCourseDetails({super.key, required this.downloadedCourse});

  @override
  State<DownloadedCourseDetails> createState() => _DownloadedCourseDetailsState();
}

class _DownloadedCourseDetailsState extends State<DownloadedCourseDetails> {
  late DownloadedCourse course;
  bool isExpanded = false;
  String courseOutcome = '';
  List<ExpandableController> expandableControllerList = [];


  @override
  void initState() {
    super.initState();
    course = widget.downloadedCourse;
    courseOutcome = ((course.outcome?? '').isNotEmpty && (course.outcome ?? '').length>150)? (course.outcome?? '').substring(0, 150): (course.outcome?? '');
    for(TopicModel topic in course.topics) {
      expandableControllerList.add(ExpandableController());
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        Padding(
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
                        Flexible(
                          child: Text(
                            course.courseName ?? '',
                            style: setTextStyle(19.0, FontWeight.w600),
                            softWrap: true,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 290,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Image.file(File(course.thumbnailPath!.replaceAll('%20', ' ')), fit: BoxFit.cover),
                    ),
                    Positioned(
                      left: 10,
                      top: 10,
                      child: Container(
                        decoration: BoxDecoration(
                            color: appColorYellow,
                            borderRadius: BorderRadius.circular(100)
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                        child: Text(course.className ?? '', style: setTextStyle(10, FontWeight.w500)),
                      ),
                    ),
                    Positioned(
                      left: 10,
                      bottom: 10,
                      child: Container(
                        decoration: BoxDecoration(
                            color: getColorFromHexString(course.courseCategory?.colorCode),
                            borderRadius: BorderRadius.circular(100)
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                        child: Row(
                          children: [
                            Image.file(File((course.courseCategory?.iconPath ?? '').replaceAll('%20', ' ')), fit: BoxFit.cover, height: 20),
                            const SizedBox(width: 4),
                            Text(course.courseCategory?.categoryName ?? '', style: setTextStyle(10, FontWeight.w500)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5),
              Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      (course.outcome ?? '').isNotEmpty?
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Course Outcome',
                                style: setTextStyle(18, FontWeight.w600),
                              )
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(26),
                                      color: getColorFromHexString(course.subjectColorCode)),
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  child: Text(
                                    course.subjectName ?? '',
                                    style: setTextStyle(10, FontWeight.w500),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [

                                    const Icon(
                                      Icons.access_time_rounded,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      '${course.durationValue} ${course.durationUnit}',
                                      style: setTextStyle(14, FontWeight.w400),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                        ],
                      ):
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(26),
                                color: getColorFromHexString(course.subjectColorCode)),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            child: Text(
                              course.subjectName ?? '',
                              style: setTextStyle(10, FontWeight.w500),
                            ),
                          ),
                          const SizedBox(width: 5),
                          if(course.durationUnit != null && course.durationValue != null)
                            Row(
                              children: [
                                const SizedBox(width: 5),
                                const Icon(
                                  Icons.access_time_rounded,
                                  size: 18,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${course.durationValue ?? ''} ${course.durationUnit ?? ''}',
                                  style: setTextStyle(14, FontWeight.w400),
                                ),
                              ],
                            )
                        ],
                      ),
                      if((course.outcome?? '').isNotEmpty)
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                HtmlWidget(
                                  html_parser.parse(
                                      (isExpanded || (course.outcome?? '').length <= 150)? (course.outcome?? ''): (course.outcome?? '').substring(0, 150)
                                  ).outerHtml,
                                  textStyle: const TextStyle(
                                      fontFamily: 'Poppins'
                                  ),
                                ),
                                if((course.outcome?? '').length > 150)
                                  GestureDetector(
                                    onTap: () {
                                      isExpanded = !isExpanded;
                                      setState(() {});
                                    },
                                    child: Text(
                                      isExpanded ? 'Read Less' : 'Read More',
                                      style: TextStyle(
                                        color: appColorYellow,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            )
                        )
                    ],
                  )
              ),
              const Divider(),
              ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: course.topics.length,
                  itemBuilder: (context, i) {
                    int? topicDuration = course.topics[i].duration == -1? course.topics[i].subtopics.length: course.topics[i].duration;
                    return Padding(
                      padding: const EdgeInsets.only(top: 20, bottom: 10, left: 20, right: 20),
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
                                animationDuration: Duration(milliseconds: 200)
                            ),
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
                                padding: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 20),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          expandableControllerList[i].expanded ?
                                          const Icon(Icons.keyboard_arrow_up_rounded,) :
                                          const Icon(Icons.keyboard_arrow_down_rounded,),
                                          const SizedBox(width: 8),
                                          Flexible(
                                            child: Text(
                                              course.topics[i].topicName ?? '',
                                              style: setTextStyle(16, FontWeight.w600),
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
                                          '$topicDuration ${(topicDuration ?? -1) > 1 ? course.topicDurationUnitAliases[1] : course.topicDurationUnitAliases[0]}',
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
                              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  if ((course.topics[i].learningObjective ?? '').isNotEmpty)
                                    Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 5),
                                        child: HtmlWidget(
                                          HtmlUnescape().convert(course.topics[i].learningObjective ?? ''),
                                          textStyle: const TextStyle(
                                              fontFamily: 'Poppins'
                                          ),
                                        )
                                    ),
                                  if ((course.topics[i].skills).isNotEmpty)
                                    Row(
                                      children: [
                                        Text(
                                          'Skills',
                                          style: setTextStyle(14, FontWeight.w600),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Wrap(
                                              spacing: 0,
                                              children: (course.topics[i].skills).map((skill) {
                                                return Tooltip(
                                                  message: skill.name,
                                                  triggerMode: TooltipTriggerMode.tap,
                                                  child: Container(
                                                    height: 40,
                                                    padding: const EdgeInsets.all(5),
                                                    child: Image.network(
                                                        (skill.fileName ?? '').contains('s3')?
                                                        (skill.fileName ?? ''):
                                                        Constants.capricsUploadsAPI + (skill.fileName ?? ''),
                                                        fit: BoxFit.fill
                                                    ),
                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                  if ((course.topics[i].methodologies).isNotEmpty)
                                    Column(
                                      children: [
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Text(
                                                'Methodology',
                                                style: setTextStyle(14, FontWeight.w600)
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                Axis.horizontal,
                                                child: Wrap(
                                                  children: (course.topics[i].methodologies).map((method) {
                                                    return Tooltip(
                                                      message: method.name,
                                                      triggerMode: TooltipTriggerMode.tap,
                                                      child: Container(
                                                        height: 40,
                                                        padding: const EdgeInsets.all(5),
                                                        child: Image.network(
                                                          method.fileName ?? '',
                                                        ),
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
                                  const SizedBox(height: 12),
                                  Column(
                                      children: (course.topics[i].subtopics).map((e) {
                                        int j = (course.topics[i].subtopics).indexOf(e);
                                        return Column(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                // debugPrint('!@# subtopic: ${e.tabs[0].toJson()}');
                                                nextScreen(context, DownloadSubtopicDetails(topicName: course.topics[i].topicName ?? '', subtopic: e, course: course));
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius: BorderRadius.circular(10),
                                                    border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1)),
                                                    boxShadow: [
                                                      BoxShadow(
                                                          color: Colors.grey.withOpacity(0.4),
                                                          offset: const Offset(0, 0),
                                                          blurRadius: 4,
                                                          spreadRadius: 0.1
                                                      )
                                                    ]
                                                ),
                                                padding: const EdgeInsets.all(10),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Flexible(
                                                          child: Text(
                                                            course.topics[i].subtopics[j].subtopicName ?? '',
                                                            style: setTextStyle(16, FontWeight.w500),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    (course.topics[i].subtopics[j].description ?? '').isNotEmpty?
                                                    Text(
                                                      course.topics[i].subtopics[j].description ?? '',
                                                      style: setTextStyle(13, FontWeight.w400),
                                                      softWrap: true,
                                                      maxLines: 4,
                                                      overflow: TextOverflow.ellipsis,
                                                    ):
                                                    const SizedBox.shrink()
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                          ],
                                        );
                                      }).toList()
                                  )

                                ],
                              )
                            )),
                      ),
                    );
                  }),
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 20),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
