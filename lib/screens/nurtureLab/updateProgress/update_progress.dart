import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/sub_topic.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/topic_screen.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_grades.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/create_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/delete_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/get_staff_progress.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/class_completion.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../models/categoryModels/course.dart';
import '../../../models/categoryModels/course_category.dart';
import '../../../models/course_details_model.dart';
import '../../../services/nurtureLab/get_course_details.dart';
import '../../../widgets/subTopicDetailsTabs/lesson_plan.dart';
import '../courseCategory/sub_topic_details.dart';

class UpdateProgress extends StatefulWidget {
  final List<CourseModel> courseList;
  final CourseCategoryModel lessonPlanCategory;
  final String currentBranchId;
  const UpdateProgress(
      {required this.courseList,
      required this.lessonPlanCategory,
      required this.currentBranchId,
      super.key});

  @override
  State<UpdateProgress> createState() => _UpdateProgressState();
}

class _UpdateProgressState extends State<UpdateProgress> {
  List<ExpandableController> expandableControllerList = [];
  String selectedGrade = 'Class', selectedSubject = 'Subject';
  List<String> gradeList = ['Class'];
  List<String> subjectList = ['Subject'];
  List<CourseModel> filteredCourses = [];
  List<CourseDetailsModel> courseDetailsList = [];
  List<CourseDetailsModel> filteredCourseDetailsList = [];
  List<Map<GradeModel, CompleteStatus>> grades = [];
  List<Map<SubTopicModel, bool>> subtopicSelection = [];
  bool courseDetailsFetched = false;
  bool showGrades = false;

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
    // debugPrint('### ${widget.courseList.length}');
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: courseDetailsFetched?
      SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(context, 'Update Progress',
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
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ));
                          }).toList(),
                          onChanged: (String? grade) {
                            setState(() {
                              selectedGrade = grade!;
                            });
                            filterCourses();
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
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ));
                          }).toList(),
                          onChanged: (String? lang) {
                            setState(() {
                              selectedSubject = lang!;
                            });
                            filterCourses();
                          },
                          decoration: textInputDecoration.copyWith(),
                        ),
                      )
                    ],
                  ),
                  for (int i = 0; i < filteredCourses.length; i++)
                    Padding(
                        padding: const EdgeInsets.only(top: 20, bottom: 10),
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
                              controller: expandableControllerList[i]..addListener(() {
                                  setState(() {});
                              }),
                              theme: const ExpandableThemeData(
                                  hasIcon: false,
                                  useInkWell: false,
                                  animationDuration: Duration(milliseconds: 200)
                              ),
                              header: Container(
                                decoration: BoxDecoration(
                                  borderRadius: expandableControllerList[i].expanded
                                      ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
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
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            expandableControllerList[i].expanded
                                                ? const Icon(Icons.keyboard_arrow_up_rounded,)
                                                : const Icon(Icons.keyboard_arrow_down_rounded,),
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    filteredCourses[i].name,
                                                    style: setTextStyle(16, FontWeight.w600),
                                                  ),
                                                  Text(
                                                    '${filteredCourseDetailsList[i].topics.length} ${filteredCourseDetailsList[i].topics.length > 1 ? widget.lessonPlanCategory.topicAliasPlural : widget.lessonPlanCategory.topicAliasSingular}',
                                                    style: setTextStyle(14, FontWeight.w400),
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
                                          const SizedBox(width: 5),
                                          Text(
                                            '${filteredCourses[i].durationValue} ${filteredCourses[i].durationUnit}',
                                            style: setTextStyle(14, FontWeight.w400),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              collapsed: Container(),
                              expanded: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
                                child: FutureBuilder(
                                    future: lessonPlanOverview(context, filteredCourses[i].id),
                                    builder: (context, snapshot) {
                                      if (snapshot.hasError || snapshot.data.toString() == 'error') {
                                        return const Text('Failed to load related tags!');
                                      }
                                      else if (!snapshot.hasData) {
                                        return const Center(child: CircularProgressIndicator(),);
                                      }
                                      else {
                                        CourseOverviewModel? courseOverview;
                                        if (snapshot.data.toString() != 'empty') {
                                          courseOverview = snapshot.data;
                                        }
                                        // debugPrint('@#@#@# ${filteredCourses[i].id} //${snapshot.data} // ${filteredCourseDetailsList[i].name}');
                                        return Column(
                                          children: [
                                            for (int j = 0; j < filteredCourseDetailsList[i].topics.length; j++)
                                              Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Flexible(
                                                        child: Text(
                                                          filteredCourseDetailsList[i].topics[j].topicName,
                                                          style: setTextStyle(15, FontWeight.w500,),
                                                          maxLines: 3,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Row(
                                                        children: [
                                                          for (int k = 0; k < ((courseOverview?.topicLevel?.length) ?? 0); k++)
                                                            if (courseOverview?.topicLevel?[k].topicId?.id == filteredCourseDetailsList[i].topics[j].id)
                                                              GestureDetector(
                                                                onTap: (){
                                                                  nextScreen(context, SubTopic(courseOverview!.topicLevel![k].categories!, filteredCourses[i]));
                                                                },
                                                                child: const ImageIcon(
                                                                  AssetImage('assets/icons/link.png'),
                                                                  size: 15,
                                                                ),
                                                              ),
                                                          const SizedBox(width: 8),
                                                          GestureDetector(
                                                            onTap: () {
                                                              nextScreen(context, TopicScreen(courseOverview: courseOverview, topic: filteredCourseDetailsList[i].topics[j], course: filteredCourses[i], currentBranchId: widget.currentBranchId));
                                                            },
                                                            child: const Icon(
                                                              Icons.info,
                                                              size: 18,
                                                            ),
                                                          ),
                                                          IconButton(
                                                            onPressed: () async{
                                                              showModalBottomSheet(
                                                                  context: context,
                                                                  builder: (context) => const SizedBox(
                                                                    width: double.maxFinite,
                                                                    child: Column(
                                                                      mainAxisSize: MainAxisSize.min,
                                                                      children: [
                                                                        Padding(
                                                                          padding: EdgeInsets.symmetric(vertical: 20),
                                                                          child: CircularProgressIndicator(),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )
                                                              );
                                                              List subtopicIdList = [];
                                                              for(int subtopicIndex =0; subtopicIndex < filteredCourseDetailsList[i].topics[j].subTopics.length; subtopicIndex++) {
                                                                subtopicIdList.add(filteredCourseDetailsList[i].topics[j].subTopics[subtopicIndex].id);
                                                              }
                                                              List filteredList = [];
                                                              filteredList = await getGradesAndProgress(
                                                                  subtopicIdList,
                                                                  filteredCourseDetailsList[i].classId
                                                              );
                                                              Navigator.pop(context);
                                                              debugPrint('###11filteredList $filteredList');
                                                              showMarkCompleteBottomSheet(context, filteredList, subtopicIdList); //filteredCourseDetailsList[i].topics[j], filteredCourseDetailsList[i].classId, true, k

                                                              // await getGrades(context, widget.currentBranchId).then((value) {
                                                              //   for (int z = 0; z < value.length; z++) {
                                                              //     if (value[z].gradeId == filteredCourseDetailsList[i].classId) {
                                                              //       grades.add({value[z]: CompleteStatus.None});
                                                              //     }
                                                              //   }
                                                              // });

                                                              // showMarkCompleteBottomSheet(context, filteredCourseDetailsList[i].topics[j], filteredCourseDetailsList[i].classId, false, -1);
                                                            },
                                                            visualDensity: const VisualDensity(horizontal: -4.0, vertical: -4.0),
                                                            icon: const Icon(
                                                              Icons.check_circle,
                                                              color: Colors.green,
                                                              size: 18,
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  const SizedBox(height: 10),
                                                  for (int k = 0; k < filteredCourseDetailsList[i].topics[j].subTopics.length; k++)
                                                    GestureDetector(
                                                      onTap: () {
                                                        nextScreen(
                                                            context,
                                                            SubTopicDetails(
                                                                filteredCourses[i],
                                                                filteredCourseDetailsList[i].topics[j].topicName,
                                                                filteredCourses[i].subjectId.colorCode,
                                                                filteredCourseDetailsList[i].topics[j].subTopics[k],
                                                                widget.currentBranchId
                                                            )
                                                        );
                                                      },
                                                      child: Container(
                                                        margin:
                                                        const EdgeInsets.only(bottom: 8),
                                                        decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(10),
                                                            border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1)),
                                                        ),
                                                        padding:
                                                        const EdgeInsets.all(10),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                Text(
                                                                  filteredCourseDetailsList[i].topics[j].subTopics[k].name,
                                                                  style: setTextStyle(16, FontWeight.w500),
                                                                ),
                                                                Row(
                                                                  children: [
                                                                    for (int l = 0; l < ((courseOverview?.subtopicLevel?.length) ?? 0); l++)
                                                                      if (courseOverview?.subtopicLevel?[l].subTopicId?.id == filteredCourseDetailsList[i].topics[j].subTopics[k].id)
                                                                        GestureDetector(
                                                                          onTap: () {
                                                                            nextScreen(context, SubTopic(courseOverview!.subtopicLevel![l].categories!, filteredCourses[i]));
                                                                          },
                                                                          child: const ImageIcon(
                                                                            AssetImage('assets/icons/link.png'),
                                                                            size: 15,
                                                                          ),
                                                                        ),
                                                                    IconButton(
                                                                      onPressed: () async{
                                                                        showModalBottomSheet(
                                                                            context: context,
                                                                            builder: (context) => const SizedBox(
                                                                                  width: double.maxFinite,
                                                                                  child: Column(
                                                                                    mainAxisSize: MainAxisSize.min,
                                                                                    children: [
                                                                                      Padding(
                                                                                        padding: EdgeInsets.symmetric(vertical: 20),
                                                                                        child: CircularProgressIndicator(),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                )
                                                                        );
                                                                        List filteredList = [];
                                                                        filteredList = await getGradesAndProgress(
                                                                            [filteredCourseDetailsList[i].topics[j].subTopics[k].id],
                                                                            filteredCourseDetailsList[i].classId
                                                                        );
                                                                        Navigator.pop(context);
                                                                        debugPrint('11filteredList $filteredList');
                                                                        showMarkCompleteBottomSheet(context, filteredList, [filteredCourseDetailsList[i].topics[j].subTopics[k].id]); //filteredCourseDetailsList[i].topics[j], filteredCourseDetailsList[i].classId, true, k
                                                                      },
                                                                      visualDensity:
                                                                      const VisualDensity(horizontal: -4.0, vertical: -4.0),
                                                                      icon: const Icon(
                                                                        Icons.check_circle,
                                                                        color: Colors.green,
                                                                        size: 18,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                )
                                                              ],
                                                            ),
                                                            Text(
                                                              filteredCourseDetailsList[i].topics[j].subTopics[k].description,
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
                                                ],
                                              ),
                                          ],
                                        );
                                      }
                                    }
                                ),
                              )),
                        ),
                      )
                ],
              ),
            ),
          ),
        ),
      ):
      const Center(child: CircularProgressIndicator()),
    );
  }

  getCompletionStatus(stat) {
    int status =0 ;
    switch(stat) {
      case CompleteStatus.None: status = 0;
      break;
      case CompleteStatus.Skip: status = 1;
      break;
      case CompleteStatus.Complete: status = 2;
    }
    return status;
  }

  Future<List> getGradesAndProgress(subtopicIdList, classId) async{
    debugPrint('### $subtopicIdList');
    // List<Map<GradeModel, CompleteStatus>> grades = [];
    List filteredList = [];
    grades = [];
    await getGrades(context, widget.currentBranchId).then((value) async{
      await getStaffProgress().then((val) {
        for (int gradeInd = 0; gradeInd < value.length; gradeInd++) {
          Map<GradeModel, CompleteStatus> map = {
            value[gradeInd]: CompleteStatus.None
          };
          // debugPrint('grade id and name: ${value[gradeInd].id} // ${value[gradeInd].gradeName}');
          for (int staffProgressInd = 0; staffProgressInd < val.length; staffProgressInd++) {
            // debugPrint('subtopic id: ${val[staffProgressInd]['subtopicId']}');
            for(String subtopicId in subtopicIdList) {
              debugPrint('### subtopic ids ${value.length} // ${val.length} $subtopicId // ${value[gradeInd].id}');
              debugPrint('${val[staffProgressInd]['subtopicId']} // ${val[staffProgressInd]['sectionId']}');
              if (val[staffProgressInd]['subtopicId'] == subtopicId && val[staffProgressInd]['sectionId'] == value[gradeInd].id) {
                // debugPrint('here');
                if(val[staffProgressInd]['completeStatus'] == 'completed'){
                  debugPrint('### in if: $subtopicId');
                  map[value[gradeInd]] =  CompleteStatus.Complete;
                }
                else {
                  debugPrint('### in else: $subtopicId');
                  map[value[gradeInd]] = val[staffProgressInd]['completeStatus'] == 'skip'? CompleteStatus.Skip: CompleteStatus.None;
                  break;
                }
                debugPrint('### out of if/else: ${map[value[gradeInd]]}');
              }
              else{
                if(subtopicIdList.length > 1){
                  debugPrint('### in outer else: $subtopicId');
                  map[value[gradeInd]] =  CompleteStatus.None;
                  // break;
                }
              }
            }

          }
          grades.add(map);
        }
      });
    });
    filteredList = await getFilteredList(classId);
    // debugPrint('IN 11filteredList $filteredList');
    return filteredList;
  }

  getFilteredList(classId) async{
    List filteredList = [];
    // debugPrint('func @@ $classId // $grades');
    for (int ind = 0; ind < grades.length; ind++) {
      if (grades[ind].keys.first.gradeId == classId) {
        filteredList.add([
          grades[ind].keys.first.sectionName,
          grades[ind][grades[ind].keys.first] == CompleteStatus.Complete,
          grades[ind].keys.first.id,
          getCompletionStatus(grades[ind][grades[ind].keys.first]),
        ]);
      }
    }
    // debugPrint('func 11filteredList $filteredList');
    return filteredList;
  }

  showMarkCompleteBottomSheet(context, gradeList, subtopicIdList /*TopicModel topic, gradeId, showGradesForSubtopic, subtopicIndex*/) {
    bool isSaving =false;
   showGrades = true /*showGradesForSubtopic*/;
   subtopicSelection = [];
    // List<bool> subtopicSelection = List.filled(topic.subTopics.length, false);
    // for(int i=0; i<topic.subTopics.length; i++){
    //   if(subtopicIndex == i){
    //     subtopicSelection.add({topic.subTopics[i]: true});
    //   } else{
    //     subtopicSelection.add({topic.subTopics[i]: false});
    //   }
    //
    // }
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => StatefulBuilder(
            builder: (context, setState) {
              return SizedBox(
                width: double.maxFinite,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: -35,
                      right: 15,
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(
                          Icons.close,
                          size: 35,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10,),
                        Row(
                          children: [
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 10),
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
                            Text(
                              'Classes Completed',
                              style: setTextStyle(20, FontWeight.w600),
                            ),

                          ],
                        ),
                        const Divider(),
                        // !showGrades?
                        // Padding(
                        //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       for (int i = 0; i < subtopicSelection.length; i++)
                        //         Row(
                        //           children: [
                        //             Checkbox(
                        //                 value: subtopicSelection[i][subtopicSelection[i].keys.first],
                        //                 activeColor: appColorYellow,
                        //                 shape: RoundedRectangleBorder(
                        //                   borderRadius: BorderRadius.circular(5),
                        //                 ),
                        //                 materialTapTargetSize:
                        //                 MaterialTapTargetSize.shrinkWrap,
                        //                 visualDensity:
                        //                 const VisualDensity(horizontal: -4.0),
                        //                 onChanged: (val) {
                        //                   setState(() {
                        //                     subtopicSelection[i][subtopicSelection[i].keys.first] = !subtopicSelection[i][subtopicSelection[i].keys.first]!;
                        //                     // subtopicSelection[i] = !subtopicSelection[i];
                        //                   });
                        //                 }),
                        //             const SizedBox(width: 10),
                        //             Text(
                        //               subtopicSelection[i].keys.first.name,
                        //               // topic.subTopics[i].name,
                        //               style: setTextStyle(17, FontWeight.w400),
                        //             )
                        //           ],
                        //         ),
                        //       bottomSheetsButton(context, 'Next', () async {
                        //               grades = [];
                        //               await getGrades(context, widget.currentBranchId).then((value) {
                        //                 for (int i = 0; i < value.length; i++) {
                        //                   if(value[i].gradeId == gradeId){
                        //                     grades.add({value[i]: CompleteStatus.None});
                        //                   }
                        //                 }
                        //               });
                        //               // debugPrint('@#@#@ Grades ${grades.length} $grades');
                        //               setState(() {
                        //                 showGrades = true;
                        //               });
                        //             }),
                        //       const SizedBox(height: 20,)
                        //     ],
                        //   ),
                        // ):
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (int i = 0; i < gradeList.length; i++)
                                Row(
                                  children: [
                                    Checkbox(
                                        value: gradeList[i][1],
                                        activeColor: appColorYellow,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                        visualDensity: const VisualDensity(horizontal: -4.0),
                                        onChanged: (val) {
                                          setState(() {
                                            gradeList[i][1] = val!;
                                          });
                                        }),
                                    const SizedBox(width: 10),
                                    Text(
                                      gradeList[i][0],
                                      style: setTextStyle(17, FontWeight.w400),
                                    )
                                  ],
                                ),
                              bottomSheetsButton(context, isSaving? 'Saving...': 'Save', isSaving? (){}: () async{
                                setState(() {
                                  isSaving = true;
                                });
                                // for(int ind =0; ind<subtopicSelection.length; ind++){
                                //   // debugPrint('!@# $ind');
                                //   if(subtopicSelection[ind][subtopicSelection[ind].keys.first] ==true){
                                //     // debugPrint('!@# h $ind // ${subtopicSelection[ind].keys.first.id}');
                                //     for(int i=0; i<grades.length; i++){
                                //       // debugPrint('!@# grade $i');
                                //       if(grades[i][grades[i].keys.first] == true){
                                //         // debugPrint('!@# grade h $i // ${grades[i].keys.first.id}');
                                //         await deleteStaffProgress(
                                //             grades[i].keys.first.id, null, null, subtopicSelection[ind].keys.first.id);
                                //         await createStaffProgress(grades[i].keys.first.id, null, null,
                                //             subtopicSelection[ind].keys.first.id, "completed");
                                //       }
                                //     }
                                //   }
                                // }
                                for (int i = 0; i < gradeList.length; i++) {
                                  for(String subtopicId in subtopicIdList) {
                                    if (gradeList[i][1]) {
                                      await deleteStaffProgress(
                                          gradeList[i][2], null, null, subtopicId);
                                      await createStaffProgress(gradeList[i][2], null, null,
                                          subtopicId, "completed");
                                    } else if(gradeList[i][3] != 1){
                                      await deleteStaffProgress(gradeList[i][2], null,
                                          null, subtopicId);
                                    }
                                  }
                                }
                                // getGradesAndProgress();
                                setState(() {
                                  isSaving = false;
                                });
                                Navigator.pop(context, gradeList);
                              }),
                              const SizedBox(height: 20,)
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              );
        }
        )
    );

  }



}
