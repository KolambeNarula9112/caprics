import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/topic_screen_functions.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/sub_topic.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/topic_screen.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

import '../../../models/categoryModels/course_category.dart';

class LessonPlanOverview extends StatefulWidget {
  final List<CourseModel> courseList;
  final CourseCategoryModel lessonPlanCategory;
  const LessonPlanOverview(
      {required this.courseList, required this.lessonPlanCategory, super.key});

  @override
  State<LessonPlanOverview> createState() => _LessonPlanOverviewState();
}

class _LessonPlanOverviewState extends State<LessonPlanOverview> {
  // late final Future<List<CourseDetailsModel>> post;
  // late final Future lessonPlan;
  // List<CourseModel> coursesList = [];
  List<ExpandableController> expandableControllerList = [];
  // bool coursesFetched = false;
  String selectedGrade = 'Class', selectedSubject = 'Subject';
  List<String> gradeList = ['Class'];
  List<String> subjectList = ['Subject'];
  List<CourseModel> filteredCourses = [];
  List<CourseDetailsModel> courseDetailsList = [];
  List<CourseDetailsModel> filteredCourseDetailsList = [];
  bool courseDetailsFetched = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.wait(widget.courseList
            .map<Future<CourseDetailsModel>>(
                (e) => getCourseDetails(context, e.id))
            .toList())
        .then((value) {
      courseDetailsList = value;
      filteredCourseDetailsList = value;
      courseDetailsFetched = true;
      setState(() {});
    });
    debugPrint('### ${widget.courseList.length}');
    for (int i = 0; i < widget.courseList.length; i++) {
      expandableControllerList.add(ExpandableController());
      // debugPrint('###$i: ${widget.courseList[i].id}');
    }

    for (int i = 0; i < widget.courseList.length; i++) {
      if (!gradeList.contains(widget.courseList[i].gradeId.name)) {
        gradeList.add(widget.courseList[i].gradeId.name);
      }
      if (!subjectList.contains(widget.courseList[i].subjectId.name)) {
        subjectList.add(widget.courseList[i].subjectId.name);
      }
    }
    filteredCourses = widget.courseList;
    // getCourses();
  }

  filterCourses() {
    filteredCourses = [];
    filteredCourseDetailsList = [];
    for (int i = 0; i < widget.courseList.length; i++) {
      if (selectedGrade == 'Class' ||
          widget.courseList[i].gradeId.name == selectedGrade) {
        if (selectedSubject == 'Subject' ||
            widget.courseList[i].subjectId.name == selectedSubject) {
          filteredCourses.add(widget.courseList[i]);
          filteredCourseDetailsList.add(courseDetailsList[i]);
        }
      }
    }
    setState(() {});
  }

  // getCourseDetailsList() async{
  //   for(int i=0 ;i< widget.courseList.length; i++){
  //     expandableControllerList.add(ExpandableController());
  //     debugPrint('###$i: ${widget.courseList[i].id}');
  //     getCourseDetails(context, widget.courseList[i].id).then((course) {
  //       courseDetailsList.add(course);
  //     });
  //     if(i==widget.courseList.length-1){
  //       coursesFetched = true;
  //       setState(() {
  //         debugPrint('here');
  //       });
  //     }
  //   }
  // }
  // getCourses() async{
  //   coursesList = await getCourseIdList(context);
  //   debugPrint('here courses list ${coursesList.length}');
  //   setState(() {
  //     for(int i=0 ;i< coursesList.length; i++){
  //       expandableControllerList.add(ExpandableController());
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    // final List<CourseModel> filteredCourses = [...widget.courseList];
    // subjectList = ['Subject'];
    // if (selectedGrade != 'Class') {
    //   filteredCourses.removeWhere((element) {
    //     return element.gradeId.name != selectedGrade;
    //   });
    //   for (int i = 0; i < filteredCourses.length; i++) {
    //     if (!subjectList.contains(filteredCourses[i].subjectId.name) &&
    //         filteredCourses[i].gradeId.name == selectedGrade) {
    //       subjectList.add(filteredCourses[i].subjectId.name);
    //     }
    //   }
    // } else {
    //   for (int i = 0; i < filteredCourses.length; i++) {
    //     if (!subjectList.contains(filteredCourses[i].subjectId.name)) {
    //       subjectList.add(filteredCourses[i].subjectId.name);
    //     }
    //   }
    // }
    // if (selectedSubject != 'Subject') {
    //   filteredCourses.removeWhere((element) {
    //     return element.subjectId.name != selectedSubject;
    //   });
    // }
    // debugPrint('lesson plan: ${courseDetailsList.length}');
    return Scaffold(
        backgroundColor: Colors.white,
        body: courseDetailsFetched
            ? SafeArea(
                child: NestedScrollView(
                  floatHeaderSlivers: true,
                  headerSliverBuilder: (context, innerBoxIsScrolled) => [
                    getBackButtonSliverAppBar(context, 'Lesson Plan Overview',
                        search: true, more: true)
                  ],
                  body: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                flex: 9,
                                child: DropdownButtonFormField(
                                  isExpanded: true,
                                  value: selectedGrade,
                                  menuMaxHeight: 150,
                                  hint: Text(
                                    'Class',
                                    style: setTextStyle(
                                        12.0, FontWeight.w700, Colors.grey),
                                  ),
                                  icon: const Icon(Icons.keyboard_arrow_down),
                                  items: gradeList.map((String item) {
                                    return DropdownMenuItem(
                                        value: item,
                                        child: Text(
                                          item,
                                          style: setTextStyle(
                                              14.0, FontWeight.w400),
                                        ));
                                  }).toList(),
                                  onChanged: (String? grade) {
                                    setState(() {
                                      selectedGrade = grade!;
                                    });
                                    filterCourses();
                                  },
                                  validator: (String? loc) {
                                    //debugPrint('location: $loc');
                                    if (loc == null) {
                                      return 'Please select a gender.';
                                    }
                                    return null;
                                  },
                                  decoration: textInputDecoration.copyWith(),
                                ),
                              ),
                              const Expanded(flex: 1, child: SizedBox()),
                              Expanded(
                                flex: 9,
                                child: DropdownButtonFormField(
                                  isExpanded: true,
                                  value: selectedSubject,
                                  menuMaxHeight: 150,
                                  hint: Text(
                                    'Subject',
                                    style: setTextStyle(
                                        12.0, FontWeight.w700, Colors.grey),
                                  ),
                                  icon: const Icon(Icons.keyboard_arrow_down),
                                  items: subjectList.map((String item) {
                                    return DropdownMenuItem(
                                        value: item,
                                        child: Text(
                                          item,
                                          style: setTextStyle(
                                              14.0, FontWeight.w400),
                                        ));
                                  }).toList(),
                                  onChanged: (String? subject) {
                                    setState(() {
                                      selectedSubject = subject!;
                                    });
                                    filterCourses();
                                  },
                                  validator: (String? loc) {
                                    //debugPrint('location: $loc');
                                    if (loc == null) {
                                      return 'Please select a language.';
                                    }
                                    return null;
                                  },
                                  decoration: textInputDecoration.copyWith(),
                                ),
                              )
                            ],
                          ),
                          ListView.builder(
                              shrinkWrap: true,
                              itemCount: filteredCourses.length,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                // debugPrint('print length: ${widget.courseList.length}');
                                return Padding(
                                  padding: const EdgeInsets.only(
                                      top: 20, bottom: 10),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
                                              offset: const Offset(0, 1),
                                              blurRadius: 4,
                                              spreadRadius: 0.5)
                                        ]),
                                    child: ExpandablePanel(
                                        controller:
                                            expandableControllerList[index]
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
                                                expandableControllerList[index]
                                                        .expanded
                                                    ? const BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(10),
                                                        topRight:
                                                            Radius.circular(10))
                                                    : BorderRadius.circular(10),
                                            color: appColorCream,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 15, vertical: 10),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Flexible(
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      expandableControllerList[
                                                                  index]
                                                              .expanded
                                                          ? const Icon(
                                                              Icons
                                                                  .keyboard_arrow_up_rounded,
                                                            )
                                                          : const Icon(
                                                              Icons
                                                                  .keyboard_arrow_down_rounded,
                                                            ),
                                                      const SizedBox(
                                                        width: 8,
                                                      ),
                                                      Flexible(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              filteredCourses[
                                                                      index]
                                                                  .name,
                                                              style:
                                                                  setTextStyle(
                                                                      15,
                                                                      FontWeight
                                                                          .w500),
                                                            ),
                                                            Text(
                                                              '${filteredCourseDetailsList[index].topics.length} ${filteredCourseDetailsList[index].topics.length > 1 ? widget.lessonPlanCategory.topicAliasPlural : widget.lessonPlanCategory.topicAliasSingular}',
                                                              style:
                                                                  setTextStyle(
                                                                      14,
                                                                      FontWeight
                                                                          .w400),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Row(
                                                  children: [
                                                    const Icon(
                                                      Icons.access_time_rounded,
                                                      size: 18,
                                                    ),
                                                    const SizedBox(
                                                      width: 5,
                                                    ),
                                                    Text(
                                                      '${filteredCourseDetailsList[index].durationValue} ${filteredCourseDetailsList[index].durationUnit.toString().toLowerCase()}',
                                                      style: setTextStyle(
                                                          14, FontWeight.w400),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        collapsed: Container(),
                                        expanded:
                                            // courseDetailsList[index].topics.isEmpty?
                                            // Container():
                                            Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15, horizontal: 12),
                                          child: Column(
                                            children: [
                                              FutureBuilder(
                                                  future: lessonPlanOverview(
                                                      context,
                                                      filteredCourses[index]
                                                          .id),
                                                  builder: (context, snapshot) {
                                                    if (snapshot.hasError ||
                                                        snapshot.data
                                                                .toString() ==
                                                            'error') {
                                                      return const Text(
                                                          'Failed to load related tags!');
                                                    } else if (!snapshot
                                                        .hasData) {
                                                      return const Center(
                                                        child:
                                                            CircularProgressIndicator(),
                                                      );
                                                    }
                                                    // else if(snapshot.data.toString() == 'empty'){
                                                    //   return Column(
                                                    //     children: [
                                                    //       const SizedBox(height: 10,),
                                                    //       Column(
                                                    //           children: courseDetailsList[index].topics.map((TopicModel topic) => Column(
                                                    //             children: [
                                                    //               GestureDetector(
                                                    //                 onTap: () {
                                                    //                   nextScreen(context, const TopicScreen());
                                                    //                 },
                                                    //                 child: Container(
                                                    //                   decoration: BoxDecoration(
                                                    //                       borderRadius: BorderRadius.circular(10),
                                                    //                       border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                                    //                   ),
                                                    //                   padding: const EdgeInsets.all(10),
                                                    //                   child: Row(
                                                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    //                     children: [
                                                    //                       Flexible(
                                                    //                         child: Column(
                                                    //                           crossAxisAlignment: CrossAxisAlignment.start,
                                                    //                           children: [
                                                    //                             Text(topic.topicName, style: setTextStyle(16, FontWeight.w500),),
                                                    //                             Text('${topic.subTopics.length} ${topic.subTopics.length>1? 'Sub-topics':'Sub-topic'}', style: setTextStyle(13, FontWeight.w400),)
                                                    //                           ],
                                                    //                         ),
                                                    //                       ),
                                                    //                       const Row(
                                                    //                         children: [
                                                    //                           Icon(Icons.remove_red_eye, size: 20,),
                                                    //                           SizedBox(width: 10,),
                                                    //                           Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                    //                           Icon(Icons.keyboard_arrow_right_rounded, size: 32,),
                                                    //                         ],
                                                    //                       )
                                                    //                     ],
                                                    //                   ),
                                                    //                 ),
                                                    //               ),
                                                    //               const SizedBox(height: 10,),
                                                    //             ],
                                                    //           )).toList()
                                                    //         // [
                                                    //         //
                                                    //         //   const SizedBox(height: 10,),
                                                    //         //   GestureDetector(
                                                    //         //     onTap: () {
                                                    //         //       nextScreen(context, const TopicScreen());
                                                    //         //     },
                                                    //         //     child: Container(
                                                    //         //       decoration: BoxDecoration(
                                                    //         //           borderRadius: BorderRadius.circular(10),
                                                    //         //           border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                                    //         //       ),
                                                    //         //       padding: const EdgeInsets.all(10),
                                                    //         //       child: Column(
                                                    //         //         children: [
                                                    //         //           Row(
                                                    //         //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    //         //             children: [
                                                    //         //               Column(
                                                    //         //                 crossAxisAlignment: CrossAxisAlignment.start,
                                                    //         //                 children: [
                                                    //         //                   Text('Topic 2', style: setTextStyle(16, FontWeight.w500),),
                                                    //         //                   Text('3 Sub-topics', style: setTextStyle(13, FontWeight.w400),)
                                                    //         //                 ],
                                                    //         //               ),
                                                    //         //               const Row(
                                                    //         //                 children: [
                                                    //         //                   Icon(Icons.remove_red_eye, size: 20,),
                                                    //         //                   SizedBox(width: 10,),
                                                    //         //                   Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                    //         //                   Icon(Icons.keyboard_arrow_right_rounded, size: 32,),
                                                    //         //                 ],
                                                    //         //               )
                                                    //         //             ],
                                                    //         //           ),
                                                    //         //           const SizedBox(height: 15,),
                                                    //         //           Row(
                                                    //         //             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    //         //             children: [
                                                    //         //               Flexible(
                                                    //         //                 child: Container(
                                                    //         //                   decoration: BoxDecoration(
                                                    //         //                     borderRadius: BorderRadius.circular(20),
                                                    //         //                     color: const Color.fromRGBO(211, 237, 255, 1),
                                                    //         //                   ),
                                                    //         //                   padding: const EdgeInsets.all(2),
                                                    //         //                   child: Row(
                                                    //         //                     mainAxisSize: MainAxisSize.min,
                                                    //         //                     children: [
                                                    //         //                       Container(
                                                    //         //                         decoration: const BoxDecoration(
                                                    //         //                           shape: BoxShape.circle,
                                                    //         //                           color: Color.fromRGBO(181, 223, 253, 1),
                                                    //         //                         ),
                                                    //         //                         height: 35,
                                                    //         //                         padding: const EdgeInsets.all(5),
                                                    //         //                         child: Image.asset('assets/icons/topicCount.png'),
                                                    //         //                       ),
                                                    //         //                       const SizedBox(width: 4,),
                                                    //         //                       Flexible(child: Text('1 Topic', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,),),
                                                    //         //                       const SizedBox(width: 4,),
                                                    //         //                     ],
                                                    //         //                   ),
                                                    //         //                 ),
                                                    //         //               ),
                                                    //         //               const SizedBox(width: 5,),
                                                    //         //               Flexible(
                                                    //         //                 child: Container(
                                                    //         //                   decoration: BoxDecoration(
                                                    //         //                     borderRadius: BorderRadius.circular(20),
                                                    //         //                     color: const Color.fromRGBO(169, 251, 218, 1),
                                                    //         //                   ),
                                                    //         //                   padding: const EdgeInsets.all(2),
                                                    //         //                   child: Row(
                                                    //         //                     mainAxisSize: MainAxisSize.min,
                                                    //         //                     children: [
                                                    //         //                       Container(
                                                    //         //                         decoration: const BoxDecoration(
                                                    //         //                           shape: BoxShape.circle,
                                                    //         //                           color: Color.fromRGBO(206, 249, 219, 1),
                                                    //         //                         ),
                                                    //         //                         height: 35,
                                                    //         //                         padding: const EdgeInsets.all(5),
                                                    //         //                         child: Image.asset('assets/icons/courseCount.png'),
                                                    //         //                       ),
                                                    //         //                       const SizedBox(width: 4,),
                                                    //         //                       Flexible(child: Text('2 Course', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,)),
                                                    //         //                       const SizedBox(width: 4,),
                                                    //         //                     ],
                                                    //         //                   ),
                                                    //         //                 ),
                                                    //         //               ),
                                                    //         //             ],
                                                    //         //           )
                                                    //         //         ],
                                                    //         //       ),
                                                    //         //     ),
                                                    //         //   )
                                                    //         // ],
                                                    //       ),
                                                    //     ],
                                                    //   );
                                                    // }
                                                    else {
                                                      CourseOverviewModel?
                                                          courseOverview;
                                                      if (snapshot.data
                                                              .toString() !=
                                                          'empty') {
                                                        courseOverview =
                                                            snapshot.data;
                                                      }
                                                      return Column(
                                                        children: [
                                                          SingleChildScrollView(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            child: Wrap(
                                                                spacing: 8,
                                                                children: courseOverview
                                                                        ?.courseLevel
                                                                        ?.map((e) =>
                                                                            GestureDetector(
                                                                              onTap: () {
                                                                                nextScreen(context, SubTopic(courseOverview!.courseLevel!, filteredCourses[index]));
                                                                              },
                                                                              child: Container(
                                                                                decoration: BoxDecoration(
                                                                                  borderRadius: BorderRadius.circular(20),
                                                                                  color: getColorFromHexString(e.categoryId?.colorCode),
                                                                                  // backgroundBlendMode: BlendMode.color
                                                                                ),
                                                                                // padding: const EdgeInsets.all(2),
                                                                                child: Row(
                                                                                  mainAxisSize: MainAxisSize.min,
                                                                                  children: [
                                                                                    Container(
                                                                                      decoration: const BoxDecoration(
                                                                                        shape: BoxShape.circle,
                                                                                        // color: Color.fromRGBO(255,226,226,1),
                                                                                      ),
                                                                                      height: 35,
                                                                                      padding: const EdgeInsets.all(3),
                                                                                      child: ClipRRect(borderRadius: BorderRadius.circular(100), child: Image.network(Constants.capricsUploadsAPI + (e.categoryId!.logo ?? ''))),
                                                                                    ),
                                                                                    const SizedBox(width: 4),
                                                                                    Flexible(
                                                                                        child: Text(
                                                                                      '${e.courses!.length} ${e.courses!.length > 1 ? e.categoryId!.courseAliasPlural : e.categoryId!.courseAliasPlural}',
                                                                                      style: setTextStyle(13, FontWeight.w500),
                                                                                      overflow: TextOverflow.ellipsis,
                                                                                    )),
                                                                                    const SizedBox(width: 8),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ))
                                                                        .toList() ??
                                                                    []),
                                                          ),
                                                          const SizedBox(
                                                            height: 10,
                                                          ),
                                                          Column(
                                                              children: filteredCourseDetailsList[
                                                                      index]
                                                                  .topics
                                                                  .map((TopicModel
                                                                          topic) =>
                                                                      Column(
                                                                        children: [
                                                                          GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              nextScreen(
                                                                                  context,
                                                                                  TopicScreen(
                                                                                    courseOverview: courseOverview,
                                                                                    topic: topic,
                                                                                    course: filteredCourses[index],
                                                                                  ));
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))),
                                                                              padding: const EdgeInsets.all(10),
                                                                              child: Column(
                                                                                children: [
                                                                                  Row(
                                                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                    children: [
                                                                                      Flexible(
                                                                                        child: Column(
                                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                                          children: [
                                                                                            Text(
                                                                                              topic.topicName,
                                                                                              style: setTextStyle(16, FontWeight.w500),
                                                                                            ),
                                                                                            Text(
                                                                                              '${topic.subTopics.length} ${topic.subTopics.length > 1 ? widget.lessonPlanCategory.subTopicAliasPlural : widget.lessonPlanCategory.subTopicAliasSingular}',
                                                                                              style: setTextStyle(13, FontWeight.w400),
                                                                                            )
                                                                                          ],
                                                                                        ),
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
                                                                                          Icon(
                                                                                            Icons.keyboard_arrow_right_rounded,
                                                                                            size: 32,
                                                                                          ),
                                                                                        ],
                                                                                      )
                                                                                    ],
                                                                                  ),
                                                                                  for (int i = 0; i < ((courseOverview?.topicLevel?.length) ?? 0); i++)
                                                                                    if (courseOverview?.topicLevel?[i].topicId?.id == topic.id)
                                                                                      SingleChildScrollView(
                                                                                        scrollDirection: Axis.horizontal,
                                                                                        child: Wrap(
                                                                                            spacing: 8,
                                                                                            children: courseOverview?.topicLevel?[i].categories
                                                                                                    ?.map((e) => GestureDetector(
                                                                                                          onTap: () {
                                                                                                            nextScreen(context, SubTopic(courseOverview!.topicLevel![i].categories!, filteredCourses[index]));
                                                                                                          },
                                                                                                          child: Container(
                                                                                                            decoration: BoxDecoration(
                                                                                                              borderRadius: BorderRadius.circular(20),
                                                                                                              color: getColorFromHexString(e.categoryId?.colorCode),
                                                                                                            ),
                                                                                                            child: Row(
                                                                                                              mainAxisSize: MainAxisSize.min,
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
                                                                                                                    '${e.courses!.length} ${e.courses!.length > 1 ? e.categoryId!.courseAliasPlural : e.categoryId!.courseAliasPlural}',
                                                                                                                    style: setTextStyle(13, FontWeight.w500),
                                                                                                                    overflow: TextOverflow.ellipsis,
                                                                                                                  ),
                                                                                                                ),
                                                                                                                const SizedBox(width: 8),
                                                                                                              ],
                                                                                                            ),
                                                                                                          ),
                                                                                                        ))
                                                                                                    .toList() ??
                                                                                                []),
                                                                                      ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          const SizedBox(
                                                                            height:
                                                                                10,
                                                                          ),
                                                                        ],
                                                                      ))
                                                                  .toList()
                                                              // [
                                                              //
                                                              //   const SizedBox(height: 10,),
                                                              //   GestureDetector(
                                                              //     onTap: () {
                                                              //       nextScreen(context, const TopicScreen());
                                                              //     },
                                                              //     child: Container(
                                                              //       decoration: BoxDecoration(
                                                              //           borderRadius: BorderRadius.circular(10),
                                                              //           border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                                              //       ),
                                                              //       padding: const EdgeInsets.all(10),
                                                              //       child: Column(
                                                              //         children: [
                                                              //           Row(
                                                              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              //             children: [
                                                              //               Column(
                                                              //                 crossAxisAlignment: CrossAxisAlignment.start,
                                                              //                 children: [
                                                              //                   Text('Topic 2', style: setTextStyle(16, FontWeight.w500),),
                                                              //                   Text('3 Sub-topics', style: setTextStyle(13, FontWeight.w400),)
                                                              //                 ],
                                                              //               ),
                                                              //               const Row(
                                                              //                 children: [
                                                              //                   Icon(Icons.remove_red_eye, size: 20,),
                                                              //                   SizedBox(width: 10,),
                                                              //                   Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                              //                   Icon(Icons.keyboard_arrow_right_rounded, size: 32,),
                                                              //                 ],
                                                              //               )
                                                              //             ],
                                                              //           ),
                                                              //           const SizedBox(height: 15,),
                                                              //           Row(
                                                              //             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              //             children: [
                                                              //               Flexible(
                                                              //                 child: Container(
                                                              //                   decoration: BoxDecoration(
                                                              //                     borderRadius: BorderRadius.circular(20),
                                                              //                     color: const Color.fromRGBO(211, 237, 255, 1),
                                                              //                   ),
                                                              //                   padding: const EdgeInsets.all(2),
                                                              //                   child: Row(
                                                              //                     mainAxisSize: MainAxisSize.min,
                                                              //                     children: [
                                                              //                       Container(
                                                              //                         decoration: const BoxDecoration(
                                                              //                           shape: BoxShape.circle,
                                                              //                           color: Color.fromRGBO(181, 223, 253, 1),
                                                              //                         ),
                                                              //                         height: 35,
                                                              //                         padding: const EdgeInsets.all(5),
                                                              //                         child: Image.asset('assets/icons/topicCount.png'),
                                                              //                       ),
                                                              //                       const SizedBox(width: 4,),
                                                              //                       Flexible(child: Text('1 Topic', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,),),
                                                              //                       const SizedBox(width: 4,),
                                                              //                     ],
                                                              //                   ),
                                                              //                 ),
                                                              //               ),
                                                              //               const SizedBox(width: 5,),
                                                              //               Flexible(
                                                              //                 child: Container(
                                                              //                   decoration: BoxDecoration(
                                                              //                     borderRadius: BorderRadius.circular(20),
                                                              //                     color: const Color.fromRGBO(169, 251, 218, 1),
                                                              //                   ),
                                                              //                   padding: const EdgeInsets.all(2),
                                                              //                   child: Row(
                                                              //                     mainAxisSize: MainAxisSize.min,
                                                              //                     children: [
                                                              //                       Container(
                                                              //                         decoration: const BoxDecoration(
                                                              //                           shape: BoxShape.circle,
                                                              //                           color: Color.fromRGBO(206, 249, 219, 1),
                                                              //                         ),
                                                              //                         height: 35,
                                                              //                         padding: const EdgeInsets.all(5),
                                                              //                         child: Image.asset('assets/icons/courseCount.png'),
                                                              //                       ),
                                                              //                       const SizedBox(width: 4,),
                                                              //                       Flexible(child: Text('2 Course', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,)),
                                                              //                       const SizedBox(width: 4,),
                                                              //                     ],
                                                              //                   ),
                                                              //                 ),
                                                              //               ),
                                                              //             ],
                                                              //           )
                                                              //         ],
                                                              //       ),
                                                              //     ),
                                                              //   )
                                                              // ],
                                                              ),
                                                        ],
                                                      );
                                                    }
                                                  }),
                                            ],
                                          ),
                                        )),
                                  ),
                                );
                              }),
                          // for(int i=0; i<courseIdList.length; i++)
                          //   Text(courseIdList.length.toString())
                        ],
                      ),
                    ),
                  ),
                ),
              )
            : const Center(
                child: CircularProgressIndicator(),
              ));
  }
}
