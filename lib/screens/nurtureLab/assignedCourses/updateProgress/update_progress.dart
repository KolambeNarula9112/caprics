import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/sub_topic_details.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseOverview/course_overview_related_courses.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseOverview/topic_screen.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/create_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/delete_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/get_staff_progress.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/not_found_alert_dialog.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';

class UpdateProgress extends StatefulWidget {
  final List<CourseModel> courseList;
  final CourseCategoryModel lessonPlanCategory;
  final String currentBranchId;
  final List<GradeModel> grades;
  const UpdateProgress({
    required this.courseList,
    required this.lessonPlanCategory,
    required this.currentBranchId,
    required this.grades,
    super.key
  });

  @override
  State<UpdateProgress> createState() => _UpdateProgressState();
}

class _UpdateProgressState extends State<UpdateProgress> {
  TextEditingController searchController = TextEditingController();
  TextEditingController reasonController = TextEditingController();
  List<ExpandableController> expandableControllerList = [];
  List<String>? selectedGrade, selectedSubject;
  List<String> uniqueGradeIds = [];
  List<String> uniqueSubjectIds = [];
  List<List<String>> gradeList = [], subjectList = [];
  List<CourseModel> filteredCourses = [];
  List<CourseDetailsModel> courseDetailsList = [];
  List<CourseDetailsModel> filteredCourseDetailsList = [];
  List<Map<GradeModel, CompleteStatus>> grades = [];
  List<GradeModel> allGrades = [];
  List staffProgressResponse = [];
  bool courseDetailsFetched = false;
  List completionStatus = [];
  List skipStatus = [];


  @override
  void initState() {
    super.initState();
    Future.wait(widget.courseList
            .map<Future<CourseDetailsModel>>(
                (e) => getCourseDetails(e.id))
            .toList())
        .then((value) {
      courseDetailsList = value;
      filteredCourseDetailsList = value;
      courseDetailsFetched = true;

      // debugPrint('### ${widget.courseList.length}');
      for (int i = 0; i < widget.courseList.length; i++) {
        expandableControllerList.add(ExpandableController());
        // debugPrint('###$i: ${widget.courseList[i].id}');
      }

      for(var grade in widget.grades) {
        if(!uniqueGradeIds.contains(grade.gradeId)) {
          gradeList.add([grade.gradeName, grade.gradeId]);
          uniqueGradeIds.add(grade.gradeId);
        }

        for(var subject in grade.sections) {
          if(subject.subject != null) {
            if(!uniqueSubjectIds.contains(subject.subject?.subjectId)){
              subjectList.add([subject.subject!.name, subject.subject!.subjectId]);
              uniqueSubjectIds.add(subject.subject!.subjectId);
            }
          }
        }
      }
      filteredCourses = widget.courseList;
      // getGradesAndStaffProgressData();
      selectedGrade = (gradeList.isNotEmpty)? gradeList[0] : selectedGrade;
      selectedSubject = (subjectList.isNotEmpty)? subjectList[0] : selectedSubject;
      filteredCourses = widget.courseList;
      // getCompletionStatusForAllCourses();
      getGradesAndProgressCallback();
      filterCourses();
      setState(() {});
    });
  }

  getGradesAndProgressCallback() async{
    await getGradesAndStaffProgressData();
    await getCompletionStatusForAllCourses();
    if(mounted) {
      setState(() {});
    }
  }

  getGradesAndStaffProgressData() async {
    allGrades =  await getGrades();
    staffProgressResponse = await getStaffProgress();
  }

  getCompletionStatusForAllCourses() async{
    completionStatus = [];
    skipStatus = [];
    for(int i=0; i<filteredCourseDetailsList.length; i++) {
      completionStatus.add([]);
      skipStatus.add([]);
      for(int j=0; j< filteredCourseDetailsList[i].topics.length; j++) {
        // debugPrint('HERE in topics');
        completionStatus[i].add([]);
        skipStatus[i].add([]);
        for(int k=0; k< (filteredCourseDetailsList[i].topics[j].subTopics.length); k++) {
          // debugPrint('HERE in subtopics');
          List completedFilteredList = [];
          List skippedFilteredList = [];
          int completedCount = 0, completeStat= -1;
          int skippedCount = 0, skippedStat= -1;
          await getGradesAndProgress(
              [filteredCourseDetailsList[i].topics[j].subTopics[k].id],
              filteredCourseDetailsList[i].classId,
              filteredCourses[i].bundleId
          ).then((value) {
                completedFilteredList = value[0];
                skippedFilteredList = value[1];
            // debugPrint('HERE is filteredList $filteredList');
            for(var grade in completedFilteredList){
              if(grade[1]) {
                completedCount++;
              }
            }
            for(var grade in skippedFilteredList) {
              if(grade[1]) {
                skippedCount++;
              }
            }
            if(completedCount == completedFilteredList.length && completedFilteredList.isNotEmpty) {
              completeStat = 2;
            } else if(completedCount > 0) {
              completeStat = 1;
            } else {
              completeStat = 0;
            }
            completionStatus[i][j].add(completeStat);
            if(skippedCount == skippedFilteredList.length && skippedFilteredList.isNotEmpty) {
              skippedStat = 2;
            } else if(skippedCount > 0) {
              skippedStat = 1;
            } else {
              skippedStat = 0;
            }
            skipStatus[i][j].add(skippedStat);
          });

        }
      }
    }
    if(mounted) {
      setState(() {});
    }
    // debugPrint('HERE: $completionStatus');
    // debugPrint('HERE: $skipStatus');
  }

  filterCourses() {
    filteredCourses = [];
    filteredCourseDetailsList = [];
    for (int i = 0; i < widget.courseList.length; i++) {
      if (widget.courseList[i].gradeId.id == selectedGrade?[1]) {
        if (widget.courseList[i].subjectId.id == selectedSubject?[1]) {
          filteredCourses.add(widget.courseList[i]);
          filteredCourseDetailsList.add(courseDetailsList[i]);
        }
      }
    }
    searchController.clear();
    getCompletionStatusForAllCourses();
    setState(() {});
  }

  geCourseSkipStatus(courseIndex) {
    var sum =0, totalSubtopic=0;
    for(int i=0; i< skipStatus[courseIndex].length; i++) {
      for(int j=0; j<skipStatus[courseIndex][i].length; j++) {
        totalSubtopic++;
        sum = (sum + skipStatus[courseIndex][i][j]) as int;
      }
    }
    if(sum == (totalSubtopic*2)) {
      return Colors.red;
    } else if (sum == 0) {
      return Colors.grey;
    } else {
      return Colors.orange;
    }
  }

  getCourseCompletionStatus(courseIndex) {
    var sum =0, totalSubtopic=0;
    for(int i=0; i< completionStatus[courseIndex].length; i++) {
      for(int j=0; j<completionStatus[courseIndex][i].length; j++) {
        totalSubtopic++;
        sum = (sum + completionStatus[courseIndex][i][j]) as int;
      }
    }
    if(sum == (totalSubtopic*2)) {
      return Colors.green;
    } else if (sum == 0) {
      return Colors.grey;
    } else {
      return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: courseDetailsFetched?
      SafeArea(
        child: CustomScrollView(
          slivers: [
            getBackButtonSliverAppBar(context, 'Update Progress'),
            SliverToBoxAdapter(
              child:
              Padding(
                padding: const EdgeInsets.only(left: 15, right:15, bottom: 10),
                child: TextFormField(
                  onChanged: (searchInput){
                    filteredCourses = widget.courseList.where((course) =>
                        (course.name.toLowerCase().contains(searchInput.toLowerCase())  && course.gradeId.id == selectedGrade?[1] && course.subjectId.id == selectedSubject?[1])
                    ).toList();
                    filteredCourseDetailsList = courseDetailsList.where((course) {
                      int index = courseDetailsList.indexOf(course);
                      return (widget.courseList[index].name.toLowerCase().contains(searchInput.toLowerCase())
                          && (widget.courseList[index].gradeId.id == selectedGrade?[1])
                          && (widget.courseList[index].subjectId.id == selectedSubject?[1])
                      );
                    }).toList();
                    setState(() {});
                    getCompletionStatusForAllCourses();
                  },
                  controller: searchController,
                  decoration: searchTextInputDecoration.copyWith(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    hintText: 'Search...',
                    hintStyle: setTextStyle(14, FontWeight.w400),
                    suffixIcon: const Padding(
                      padding: EdgeInsets.only(
                          top: 12, bottom: 12, right: 20),
                      child: ImageIcon(
                          AssetImage('assets/icons/search.png')),
                    ),
                  ),
                ),
              ),
            ),
            SliverAppBar(
              pinned: true,
              surfaceTintColor: Colors.white,
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      flex: 12,
                      child: DropdownButton2(
                        isExpanded: true,
                        underline: Container(),
                        value: selectedGrade,
                        buttonStyleData: ButtonStyleData(
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: appColorYellow,
                                  width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.only(right: 10)
                        ),
                        iconStyleData: const IconStyleData(
                            icon: Icon(Icons.keyboard_arrow_down_rounded)),
                        dropdownStyleData: DropdownStyleData(
                            maxHeight: 200,
                            scrollbarTheme: ScrollbarThemeData(
                                thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                            )
                        ),
                        menuItemStyleData: const MenuItemStyleData(
                            height: 50
                        ),
                        hint: Text(
                          '-- select --',
                          style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                        ),
                        items: gradeList.map((grade) {
                          return DropdownMenuItem(
                              value: grade,
                              child: Text(
                                grade[0],
                                style: setTextStyle(14.0, FontWeight.w400),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ));
                        }).toList(),
                        onChanged: (changedGrade) {
                          selectedGrade = changedGrade as List<String>;
                          filterCourses();
                        },
                      ),
                    ),
                    const Expanded(flex: 1, child: SizedBox()),
                    Expanded(
                      flex: 12,
                      child: DropdownButton2(
                        isExpanded: true,
                        underline: Container(),
                        value: selectedSubject,
                        buttonStyleData: ButtonStyleData(
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: appColorYellow,
                                  width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.only(right: 10)
                        ),
                        iconStyleData: const IconStyleData(
                            icon: Icon(Icons.keyboard_arrow_down_rounded)),
                        dropdownStyleData: DropdownStyleData(
                            maxHeight: 200,
                            scrollbarTheme: ScrollbarThemeData(
                                thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                            )
                        ),
                        menuItemStyleData: const MenuItemStyleData(
                            height: 50
                        ),
                        hint: Text(
                          '-- select --',
                          style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                        ),
                        items: subjectList.map((subject) {
                          return DropdownMenuItem(
                              value: subject,
                              child: Text(
                                subject[0],
                                style: setTextStyle(14.0, FontWeight.w400),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ));
                        }).toList(),
                        onChanged: (changedSubject) {
                          selectedSubject = changedSubject as List<String>;
                          filterCourses();
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
            filteredCourses.isEmpty?
            SliverToBoxAdapter(child: Center(child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text('No courses available!', style: setTextStyle(18, FontWeight.w500),),
            ))):
            SliverList(
                delegate: SliverChildBuilderDelegate(
                    (context, i) {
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
                                  padding: const EdgeInsets.only(left: 15, right: 20, top: 10, bottom: 10),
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
                                      const SizedBox(width: 5),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          if(filteredCourses[i].durationValue > 0)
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
                                            ),
                                          const SizedBox(height: 4),
                                          if(filteredCourseDetailsList[i].topics.isNotEmpty)
                                            Row(
                                              children: [
                                                InkWell(
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: skipStatus.isNotEmpty? geCourseSkipStatus(i): Colors.grey,
                                                    ),
                                                    child: const Icon(
                                                      Icons.close,
                                                      color: Colors.white,
                                                      size: 16,
                                                    ),
                                                  ),
                                                  onTap: () async{
                                                    showModalBottomSheet(
                                                        context: context,
                                                        builder: (context) => SizedBox(
                                                          width: double.maxFinite,
                                                          child: Column(
                                                            mainAxisSize: MainAxisSize.min,
                                                            children: [
                                                              Padding(
                                                                padding: const EdgeInsets.symmetric(vertical: 20),
                                                                child: getCircularProgressIndicator(),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                    );
                                                    List subtopicIdList = [];
                                                    for(int j=0; j<filteredCourseDetailsList[i].topics.length; j++) {
                                                      for(int subtopicIndex =0; subtopicIndex < (filteredCourseDetailsList[i].topics[j].subTopics.length); subtopicIndex++) {
                                                        subtopicIdList.add(filteredCourseDetailsList[i].topics[j].subTopics[subtopicIndex].id);
                                                      }
                                                    }
                                                    List filteredList = [];
                                                    await getGradesAndStaffProgressData();
                                                    await getGradesAndProgress(
                                                        subtopicIdList,
                                                        filteredCourseDetailsList[i].classId,
                                                        filteredCourses[i].bundleId,
                                                        search: 'skip'
                                                    ).then((value) {
                                                      filteredList = value[1];
                                                    });
                                                    debugPrint('getting topic list $filteredList');
                                                    // debugPrint('getting topic list sum ${completionStatus[i][j].reduce((sum, e) => sum+e)}');
                                                    Navigator.pop(context);
                                                    if(filteredList.isNotEmpty) {
                                                      showMarkSkipBottomSheet(context, filteredList, subtopicIdList);
                                                    } else {
                                                      showNotFoundAlertDialog(context, 'You do not have access to update progress for this course!', 1);
                                                    }
                                                  },
                                                ),
                                                const SizedBox(width: 8),
                                                InkWell(
                                                  onTap: () async{
                                                    showModalBottomSheet(
                                                        context: context,
                                                        builder: (context) => SizedBox(
                                                          width: double.maxFinite,
                                                          child: Column(
                                                            mainAxisSize: MainAxisSize.min,
                                                            children: [
                                                              Padding(
                                                                padding: const EdgeInsets.symmetric(vertical: 20),
                                                                child: getCircularProgressIndicator(),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                    );
                                                    List subtopicIdList = [];
                                                    for(int j=0; j<filteredCourseDetailsList[i].topics.length; j++) {
                                                      for(int subtopicIndex =0; subtopicIndex < (filteredCourseDetailsList[i].topics[j].subTopics.length); subtopicIndex++) {
                                                        subtopicIdList.add(filteredCourseDetailsList[i].topics[j].subTopics[subtopicIndex].id);
                                                      }
                                                    }
                                                    List filteredList = [];
                                                    await getGradesAndStaffProgressData();
                                                    await getGradesAndProgress(
                                                        subtopicIdList,
                                                        filteredCourseDetailsList[i].classId,
                                                        filteredCourses[i].bundleId,
                                                        search: 'completed'
                                                    ).then((value) {
                                                      filteredList = value[0];
                                                    });
                                                    debugPrint('getting topic list $filteredList');
                                                    // debugPrint('getting topic list sum ${completionStatus[i][j].reduce((sum, e) => sum+e)}');
                                                    Navigator.pop(context);
                                                    if(filteredList.isNotEmpty) {
                                                      showMarkCompleteBottomSheet(context, filteredList, subtopicIdList);
                                                    } else {
                                                      showNotFoundAlertDialog(context, 'You do not have access to update progress for this course!', 1);
                                                    }
                                                  },
                                                  child: Icon(
                                                    Icons.check_circle,
                                                    color: completionStatus.isNotEmpty? getCourseCompletionStatus(i): Colors.grey,
                                                    size: 19,
                                                  ),
                                                ),
                                              ],
                                            )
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
                                        return Center(child: CircularProgressIndicator(color: appColorYellow,),);
                                      }
                                      else {
                                        CourseOverviewModel? courseOverview;
                                        if (snapshot.data.toString() != 'empty') {
                                          courseOverview = snapshot.data;
                                        }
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
                                                          filteredCourseDetailsList[i].topics[j].topicName ?? "",
                                                          style: setTextStyle(15, FontWeight.w500,),
                                                          maxLines: 3,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 5),
                                                      Row(
                                                        children: [
                                                          for (int k = 0; k < ((courseOverview?.topicLevel?.length) ?? 0); k++)
                                                            if ((courseOverview?.topicLevel?[k].topicId?.id == filteredCourseDetailsList[i].topics[j].id) && courseOverview!.topicLevel![k].categories!.isNotEmpty)
                                                              GestureDetector(
                                                                onTap: (){
                                                                  nextScreen(context, CourseOverviewRelatedCourses(courseOverview!.topicLevel![k].categories!, filteredCourses[i], 0));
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
                                                          const SizedBox(width: 8),
                                                          InkWell(
                                                            onTap: () async{
                                                              showModalBottomSheet(
                                                                  context: context,
                                                                  builder: (context) => SizedBox(
                                                                    width: double.maxFinite,
                                                                    child: Column(
                                                                      mainAxisSize: MainAxisSize.min,
                                                                      children: [
                                                                        Padding(
                                                                          padding: const EdgeInsets.symmetric(vertical: 20),
                                                                          child: getCircularProgressIndicator(),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )
                                                              );
                                                              List subtopicIdList = [];
                                                              for(int subtopicIndex =0; subtopicIndex < (filteredCourseDetailsList[i].topics[j].subTopics.length); subtopicIndex++) {
                                                                subtopicIdList.add(filteredCourseDetailsList[i].topics[j].subTopics[subtopicIndex].id);
                                                              }
                                                              List filteredList = [];
                                                              await getGradesAndStaffProgressData();
                                                              await getGradesAndProgress(
                                                                  subtopicIdList,
                                                                  filteredCourseDetailsList[i].classId,
                                                                  filteredCourses[i].bundleId,
                                                                  search: 'skip'
                                                              ).then((value) {
                                                                filteredList = value[1];
                                                              });
                                                              Navigator.pop(context);
                                                              if(filteredList.isNotEmpty) {
                                                                showMarkSkipBottomSheet(context, filteredList, subtopicIdList);
                                                              } else {
                                                                showNotFoundAlertDialog(context, 'You do not have access to update progress for this course!', 1);
                                                              }

                                                            },
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                shape: BoxShape.circle,
                                                                color: (skipStatus.isEmpty || skipStatus[i][j].isEmpty)? Colors.grey:  ((skipStatus[i][j].reduce((sum, e) => sum+e)) == (skipStatus[i][j].length)*2)? Colors.red: ((skipStatus[i][j].reduce((sum, e) => sum+e))==0? Colors.grey: Colors.orange),
                                                              ),
                                                              child: const Icon(
                                                                Icons.close,
                                                                color: Colors.white,
                                                                size: 16,
                                                              ),
                                                            ),
                                                          ),
                                                          const SizedBox(width: 8),
                                                          InkWell(
                                                            onTap: () async{
                                                              showModalBottomSheet(
                                                                  context: context,
                                                                  builder: (context) => SizedBox(
                                                                    width: double.maxFinite,
                                                                    child: Column(
                                                                      mainAxisSize: MainAxisSize.min,
                                                                      children: [
                                                                        Padding(
                                                                          padding: const EdgeInsets.symmetric(vertical: 20),
                                                                          child: getCircularProgressIndicator(),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )
                                                              );
                                                              List subtopicIdList = [];
                                                              for(int subtopicIndex =0; subtopicIndex < (filteredCourseDetailsList[i].topics[j].subTopics.length ); subtopicIndex++) {
                                                                subtopicIdList.add(filteredCourseDetailsList[i].topics[j].subTopics[subtopicIndex].id);
                                                              }
                                                              List filteredList = [];
                                                              await getGradesAndStaffProgressData();
                                                              await getGradesAndProgress(
                                                                  subtopicIdList,
                                                                  filteredCourseDetailsList[i].classId,
                                                                  filteredCourses[i].bundleId,
                                                                  search: 'completed'
                                                              ).then((value) {
                                                                filteredList = value[0];
                                                              });
                                                              Navigator.pop(context);
                                                              if(filteredList.isNotEmpty) {
                                                                showMarkCompleteBottomSheet(context, filteredList, subtopicIdList);
                                                              } else {
                                                                showNotFoundAlertDialog(context, 'You do not have access to update progress for this course!', 1);
                                                              }
                                                            },
                                                            child: Icon(
                                                              Icons.check_circle,
                                                              color: (completionStatus.isEmpty || completionStatus[i][j].isEmpty)? Colors.grey:  ((completionStatus[i][j].reduce((sum, e) => sum+e)) == (completionStatus[i][j].length)*2)? Colors.green: ((completionStatus[i][j].reduce((sum, e) => sum+e))==0? Colors.grey: Colors.orange),
                                                              size: 19,
                                                            ),
                                                          ),
                                                          const SizedBox(width: 8,)
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  const SizedBox(height: 10),
                                                  for (int k = 0; k < (filteredCourseDetailsList[i].topics[j].subTopics.length); k++)
                                                    GestureDetector(
                                                      onTap: () {
                                                        nextScreen(
                                                            context,
                                                            SubTopicDetails(
                                                                filteredCourses[i],
                                                                filteredCourseDetailsList[i].topics[j].topicName ?? '',
                                                                filteredCourseDetailsList[i].topics[j].subTopics[k],
                                                                getGradesAndProgressCallback
                                                            )
                                                        );
                                                      },
                                                      child: Container(
                                                        margin: const EdgeInsets.only(bottom: 8),
                                                        decoration: BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(10),
                                                          border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1)),
                                                          boxShadow: [
                                                            BoxShadow(color: Colors.grey.withOpacity(0.4), offset: const Offset(0, 0), blurRadius: 4, spreadRadius: 0.1)
                                                          ]
                                                        ),
                                                        padding: const EdgeInsets.only(left: 10, top: 10, bottom: 10),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                Flexible(
                                                                  child: Text(
                                                                    filteredCourseDetailsList[i].topics[j].subTopics[k].name,
                                                                    style: setTextStyle(16, FontWeight.w500),
                                                                  ),
                                                                ),
                                                                const SizedBox(width: 5),
                                                                Row(
                                                                  children: [
                                                                    for (int l = 0; l < ((courseOverview?.subtopicLevel?.length) ?? 0); l++)
                                                                      if (courseOverview?.subtopicLevel?[l].subTopicId?.id == filteredCourseDetailsList[i].topics[j].subTopics[k].id)
                                                                        GestureDetector(
                                                                          onTap: () {
                                                                            nextScreen(context, CourseOverviewRelatedCourses(courseOverview!.subtopicLevel![l].categories!, filteredCourses[i], 0));
                                                                          },
                                                                          child: const ImageIcon(
                                                                            AssetImage('assets/icons/link.png'),
                                                                            size: 15,
                                                                          ),
                                                                        ),
                                                                    const SizedBox(width: 5),
                                                                    InkWell(
                                                                      onTap: () async{
                                                                        showModalBottomSheet(
                                                                            context: context,
                                                                            builder: (context) => SizedBox(
                                                                              width: double.maxFinite,
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.min,
                                                                                children: [
                                                                                  Padding(
                                                                                    padding: const EdgeInsets.symmetric(vertical: 20),
                                                                                    child: CircularProgressIndicator(color: appColorYellow,),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            )
                                                                        );
                                                                        List filteredList = [];
                                                                        await getGradesAndStaffProgressData();
                                                                        await getGradesAndProgress(
                                                                            [filteredCourseDetailsList[i].topics[j].subTopics[k].id],
                                                                            filteredCourseDetailsList[i].classId,
                                                                            filteredCourses[i].bundleId,
                                                                            search: 'skip'
                                                                        ).then((value) {
                                                                          filteredList = value[1];
                                                                        });
                                                                        Navigator.pop(context);
                                                                        // debugPrint('11filteredList $filteredList');
                                                                        if(filteredList.isNotEmpty) {
                                                                          showMarkSkipBottomSheet(context, filteredList, [filteredCourseDetailsList[i].topics[j].subTopics[k].id]); //filteredCourseDetailsList[i].topics[j], filteredCourseDetailsList[i].classId, true, k
                                                                        } else {
                                                                          showNotFoundAlertDialog(context, 'You do not have access to update progress for this course!', 1);
                                                                        }
                                                                      },
                                                                      child: Container(
                                                                        decoration: BoxDecoration(
                                                                          shape: BoxShape.circle,
                                                                          color: skipStatus.isEmpty? Colors.grey: skipStatus[i][j][k] == 2? Colors.red: (skipStatus[i][j][k] == 1 ? Colors.orange: Colors.grey),
                                                                        ),
                                                                        child: const Icon(
                                                                          Icons.close,
                                                                          color: Colors.white,
                                                                          size: 16,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    const SizedBox(width: 8),
                                                                    InkWell(
                                                                      onTap: () async{
                                                                        showModalBottomSheet(
                                                                            context: context,
                                                                            builder: (context) => SizedBox(
                                                                              width: double.maxFinite,
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.min,
                                                                                children: [
                                                                                  Padding(
                                                                                    padding: const EdgeInsets.symmetric(vertical: 20),
                                                                                    child: CircularProgressIndicator(color: appColorYellow,),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            )
                                                                        );
                                                                        List filteredList = [];
                                                                        await getGradesAndStaffProgressData();
                                                                        await getGradesAndProgress(
                                                                            [filteredCourseDetailsList[i].topics[j].subTopics[k].id],
                                                                            filteredCourseDetailsList[i].classId,
                                                                            filteredCourses[i].bundleId,
                                                                            search: 'completed'
                                                                        ).then((value) {
                                                                          filteredList = value[0];
                                                                        });
                                                                        Navigator.pop(context);
                                                                        // debugPrint('11filteredList $filteredList');
                                                                        if(filteredList.isNotEmpty) {
                                                                          showMarkCompleteBottomSheet(context, filteredList, [filteredCourseDetailsList[i].topics[j].subTopics[k].id]); //filteredCourseDetailsList[i].topics[j], filteredCourseDetailsList[i].classId, true, k
                                                                        } else {
                                                                          showNotFoundAlertDialog(context, 'You do not have access to update progress for this course!', 1);
                                                                        }
                                                                      },
                                                                      child: Icon(
                                                                        Icons.check_circle,
                                                                        color: completionStatus.isEmpty? Colors.grey: completionStatus[i][j][k] == 2? Colors.green: (completionStatus[i][j][k] == 1 ? Colors.orange: Colors.grey),
                                                                        size: 19,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(width: 8)
                                                                  ],
                                                                )
                                                              ],
                                                            ),
                                                            (filteredCourseDetailsList[i].topics[j].subTopics[k].description ).isNotEmpty?
                                                            Text(
                                                              filteredCourseDetailsList[i].topics[j].subTopics[k].description,
                                                              style: setTextStyle(
                                                                  13, FontWeight.w400),
                                                              softWrap: true,
                                                              maxLines: 4,
                                                              overflow:
                                                              TextOverflow.ellipsis,
                                                            ):
                                                            const SizedBox.shrink()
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
                      );
                    },
                  childCount: filteredCourses.length
                )
            )
          ],
        ),
      ):
      Center(child: CircularProgressIndicator(color: appColorYellow,)),
    );
  }

  getCompletionStatus(stat) {
    int status =0 ;
    switch(stat) {
      case CompleteStatus.none: status = 0;
      break;
      case CompleteStatus.skip: status = 1;
      break;
      case CompleteStatus.complete: status = 2;
    }
    return status;
  }

  Future<bool> updateProgressAccess(gradeInd, bundleId) async{
    for(Map<String, SectionAccessModel> ele in Constants.sections) {
      if(ele.keys.first == bundleId && ele.values.first.sectionId?.id == allGrades[gradeInd].id) {
        return (ele.values.first.updateProgress ?? false);
      }
    }
    return false;
  }

  Future<List> getGradesAndProgress(subtopicIdList, classId, bundleId,{search}) async {
    List filteredList = [];
    grades = [];
    for (int gradeInd = 0; gradeInd < allGrades.length; gradeInd++) {
      bool updateProgressAccessStatus = false;
      await updateProgressAccess(gradeInd, bundleId).then((value) {
        updateProgressAccessStatus = value;
      });
      if(!updateProgressAccessStatus) {
        continue;
      }
      Map<GradeModel, CompleteStatus> map = {
        allGrades[gradeInd]: CompleteStatus.none
      };
      for(String subtopicId in subtopicIdList) {
        for (int staffProgressInd = 0; staffProgressInd < staffProgressResponse.length; staffProgressInd++) {
          if (staffProgressResponse[staffProgressInd]['subtopicId'] == subtopicId && staffProgressResponse[staffProgressInd]['sectionId'] == allGrades[gradeInd].id) {
            if(search == null){
              if(staffProgressResponse[staffProgressInd]['completeStatus'] == 'completed') {
                map[allGrades[gradeInd]] =  CompleteStatus.complete;
              } else {
                map[allGrades[gradeInd]] =  CompleteStatus.skip;
              }
              break;
            }
            else if(search == 'completed') {
              if(staffProgressResponse[staffProgressInd]['completeStatus'] == 'completed') {
                map[allGrades[gradeInd]] =  CompleteStatus.complete;
              }
              break;
            }
            else if(search == 'skip') {
              if(staffProgressResponse[staffProgressInd]['completeStatus'] == 'skip') {
                map[allGrades[gradeInd]] =  CompleteStatus.skip;
              }
              break;
            }

          }
          else {
            map[allGrades[gradeInd]] =  CompleteStatus.none;
          }
        }
        if(map[allGrades[gradeInd]] == CompleteStatus.none) {
          break;
        }
      }
      grades.add(map);
    }
    // debugPrint('grades $grades');
    filteredList = await getFilteredList(classId);
    return filteredList;
  }

  getFilteredList(classId) async{
    List completedFilteredList = [];
    List skippedFilteredList = [];
    for (int ind = 0; ind < grades.length; ind++) {
      if (grades[ind].keys.first.gradeId == classId) {
        completedFilteredList.add([
          grades[ind].keys.first.sectionName,
          grades[ind][grades[ind].keys.first] == CompleteStatus.complete,
          grades[ind].keys.first.id,
          getCompletionStatus(grades[ind][grades[ind].keys.first]),
        ]);
        skippedFilteredList.add([
          grades[ind].keys.first.sectionName,
          grades[ind][grades[ind].keys.first] == CompleteStatus.skip,
          grades[ind].keys.first.id,
          getCompletionStatus(grades[ind][grades[ind].keys.first]),
        ]);
      }
    }
    return [completedFilteredList, skippedFilteredList];
  }

  showMarkCompleteBottomSheet(context, gradeList, subtopicIdList) {
    // debugPrint('print1 $gradeList');
    // debugPrint('print2 $subtopicIdList');
    bool isSaving =false;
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

                              bottomSheetsButton(context, 'Save', () async{
                                setState(() {
                                  isSaving = true;
                                });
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
                                await getGradesAndStaffProgressData();
                                await getCompletionStatusForAllCourses();
                                setState(() {
                                  isSaving = false;
                                });
                                Navigator.pop(context, gradeList);
                              }, tapped: isSaving),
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

  showMarkSkipBottomSheet(context, gradeList, subtopicIdList) {
    debugPrint('print1 $gradeList');
    debugPrint('print2 $subtopicIdList');
    bool isSaving =false;
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                child: SizedBox(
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
                                'Classes Skipped',
                                style: setTextStyle(20, FontWeight.w600),
                              ),

                            ],
                          ),
                          const Divider(),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  controller: reasonController,
                                  decoration: bottomSheetTextInputDecoration.copyWith(
                                    hintText: 'Give reason here.',
                                    hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5),
                                    ),
                                  ),
                                ),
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
                                          },
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        gradeList[i][0],
                                        style: setTextStyle(17, FontWeight.w400),
                                      )
                                    ],
                                  ),

                                bottomSheetsButton(context, 'Save', () async{
                                  setState(() {
                                    isSaving = true;
                                  });
                                  for (int i = 0; i < gradeList.length; i++) {
                                    for(String subtopicId in subtopicIdList) {
                                      if (gradeList[i][1]) {
                                        await deleteStaffProgress(
                                            gradeList[i][2], null, null, subtopicId);
                                        await createStaffProgress(gradeList[i][2], null, null,
                                            subtopicId, "skip", reason: reasonController.text);
                                      } else if(gradeList[i][3] != 2){
                                        await deleteStaffProgress(gradeList[i][2], null,
                                            null, subtopicId);
                                      }
                                    }
                                  }
                                  await getGradesAndStaffProgressData();
                                  await getCompletionStatusForAllCourses();
                                  setState(() {
                                    isSaving = false;
                                  });
                                  Navigator.pop(context, gradeList);
                                }, tapped: isSaving),
                                const SizedBox(height: 20,)
                              ],
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
        }
        )
    ).whenComplete(() => reasonController.clear());

  }



}
