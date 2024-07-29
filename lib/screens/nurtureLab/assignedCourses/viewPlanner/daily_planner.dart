import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/viewPlannerModels/course_planner_by_course_id.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/sub_topic_details.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseOverview/course_overview_related_courses.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/viewPlanner/view_planner_all_subtopics_day_wise.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/create_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/delete_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/get_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/viewPlanner/get_planner_by_course_id.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/services/nurtureLab/get_grades.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/not_found_alert_dialog.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DailyPlanner extends StatefulWidget {
  final CourseModel course;
  final CourseCategoryModel courseCategory;
  final List<CourseModel> courses;
  const DailyPlanner({required this.course, required this.courseCategory, required this.courses, super.key});

  @override
  State<DailyPlanner> createState() => _DailyPlannerState();
}

class _DailyPlannerState extends State<DailyPlanner> with TickerProviderStateMixin{

  late CourseModel course;
  late CourseDetailsModel courseDetails;
  List<CoursePlannerByCourseIdModel> coursePlanner = [];
  CoursePlannerByCourseIdModel? currentPlanner;
  bool dataFetched = false, gradesFetched = false;
  String isSelected = '', currentSubtopicId = '';
  List<Details> details = [];
  late CourseModel selectedCourse;
  late TabController tabController;
  List uniqueDays = [], subtopicIds = [], completeStatus = [];
  List<GradeModel> accessibleSections= [];
  List<Map<GradeModel, CompleteStatus>> gradesList = [];
  List<ExpandableController> expandableControllerList = [];
  int complete = 0;
  double animationsHeight = 0;
  final GlobalKey key = GlobalKey();

  @override
  void initState() {
    super.initState();

    course = widget.course;
    selectedCourse = widget.course;
    filterCourse();
  }

  filterCourse() async {
    getAccessibleSections();
    await getCourseDetails(course.id).then((value) {
      courseDetails = value;
    });
    getPlannerByCourseId(course.id).then((value) {
      uniqueDays = [];
      if(value != 'failed') {
        if(value.runtimeType == String) {
          showSnackbar(context, 'No topic found');
          tabController = TabController(length: 0, vsync: this);
          popScreen(context);
        }
        else {
          coursePlanner = value;
          for(CoursePlannerByCourseIdModel item in value) {
            for(Details detail in (item.details ?? [])) {
              if(!uniqueDays.contains(detail.day)) {
                uniqueDays.add(detail.day);
              }
            }
          }
          uniqueDays.sort();
          if(uniqueDays.isNotEmpty){
            isSelected = uniqueDays[0];
            if(mounted) {
              tabController = TabController(length: uniqueDays.length, vsync: this);
            }
            tabController.addListener(() {
              // debugPrint('swiped ${tabController.index}');
              isSelected = uniqueDays[tabController.index];
              getTopics();
              setState(() {});
            });
          }
          if(coursePlanner.isNotEmpty) {
            currentPlanner = value[0];
            getTopics();
          }
          dataFetched = true;
          setState(() {});
        }
      } else {
        showSnackbar(context, 'error!');
        popScreen(context);
      }
    });
  }

  Future<bool> updateProgressAccess(sectionId) async{
    for(var ele in Constants.sections) {
      if(ele.keys.first == course.bundleId && ele.values.first.sectionId?.id == sectionId) {
        return ele.values.first.updateProgress ?? false;
      }
    }
    return false;
  }

  Future getAccessibleSections() async {
    accessibleSections = [];
    await getGrades().then((value) {
      for(var grade in value) {
        for(Map<String, SectionAccessModel> ele in Constants.sections) {
          if(ele.keys.first == course.bundleId && ele.values.first.sectionId?.id == grade.id &&
              (ele.values.first.updateProgress ?? false)) {
            accessibleSections.add(grade);
            break;
          }
        }
      }
      debugPrint('accessibleSections: $accessibleSections');
      if(mounted) {
        setState(() {});
      }
    });
    // return accessibleSections;
  }

  callbackFunction() {
    getMarkedCompleted();
    getGradesAndProgress(currentSubtopicId);
  }

  getMarkedCompleted() async {
    // debugPrint('completeStatus enter: $completeStatus');
    bool found=false; completeStatus = [];
    await getStaffProgress().then((staffProgress) async {
      if(accessibleSections.isNotEmpty) {
        for(var subtopicId in subtopicIds) {
          List completionForEachGrade = [];
          for(var grade in accessibleSections) {
            found = false;
            for(var progress in staffProgress) {
              if(subtopicId == progress['subtopicId'] && grade.id == progress['sectionId'] && progress['completeStatus'] == 'completed') {
                found = true;
                break;
              }
            }
            if(found) {
              completionForEachGrade.add(1);
            } else {
              completionForEachGrade.add(0);
            }
          }
          completeStatus.add(completionForEachGrade);
        }
      }
      // debugPrint('completeStatus exit: $completeStatus');
      if(mounted) {
        setState(() {});
      }
    });
  }

  getGradesAndProgress(subtopicId) async {
    await getGrades().then((value) async {
      // gradesList = value;
      gradesList = [];
      await getStaffProgress().then((val) async{
        for (int j = 0; j < value.length; j++) {
          bool updateProgressAccessStatus = false;
          await updateProgressAccess(value[j].id).then((value) {
            updateProgressAccessStatus = value;
          });
          if(!updateProgressAccessStatus) {
            continue;
          }
          Map<GradeModel, CompleteStatus> map = {
            value[j]: CompleteStatus.none
          };
          for (int i = 0; i < val.length; i++) {
            if (val[i]['subtopicId'] == subtopicId &&
                val[i]['sectionId'] == value[j].id) {
              // print(val[i]);
              map[value[j]] = val[i]['completeStatus'] == 'skip'
                  ? CompleteStatus.skip
                  : CompleteStatus.complete;
              break;
            }
          }
          gradesList.add(map);
        }
      });
    });
    if(mounted) {
      setState(() { gradesFetched = true; });
    }
    // debugPrint('here in get staff: $gradesList');
    // getButtonsColor();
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

  getButtonColor(index) {
    // debugPrint('### in $completeStatus');
    complete = 0;
    for(int i=0; i<accessibleSections.length; i++) {
      if(index < completeStatus.length) {
        if(i < completeStatus[index].length) {
          complete += (completeStatus[index][i] as int);
        }
      }
    }

    if(complete == 0) {
      return 0;
    } else if (complete == accessibleSections.length) {
      return 2;
    } else {
      return 1;
    }
  }

  getTopics() {
    details = [];
    expandableControllerList = [];
    subtopicIds = [];
    for(Details detail in (currentPlanner?.details ?? [])) {
      if(detail.day == isSelected) {
        if(detail.topic != null) {
          details.add(detail);
          subtopicIds.add(detail.id);
          expandableControllerList.add(ExpandableController(initialExpanded: true));
        }
      }
    }
    getMarkedCompleted();
  }

  filterFunction(){
    animationsHeight = (animationsHeight == 50 ? 0: 50) ;
    setState(() {
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, course.name, back: true, filter: true, filterFunction: filterFunction ),
      body: dataFetched?
      SafeArea(
        child:Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                height: animationsHeight,
                child: DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedCourse,
                  buttonStyleData: ButtonStyleData(
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: appColorYellow,
                            width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                  ),
                  iconStyleData: const IconStyleData(icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  dropdownStyleData: DropdownStyleData(
                      maxHeight: 200,
                      scrollbarTheme: ScrollbarThemeData(
                          thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                      )
                  ),
                  menuItemStyleData: const MenuItemStyleData(
                      height: 40
                  ),
                  hint: Text(
                    '-- select --',
                    style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                  ),
                  items: widget.courses.map((course) {
                    return DropdownMenuItem(
                        value: course,
                        child: Text(
                          course.name,
                          style: setTextStyle(14.0, FontWeight.w400),
                        ));
                  }).toList(),
                  onChanged: (item) {
                    selectedCourse = item as CourseModel;
                    course = item;
                    filterCourse();
                    setState(() {});
                  },
                ),
              ),
              if(animationsHeight == 50)
                const SizedBox(height: 10),
              coursePlanner.isEmpty?
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                child: Text(
                  'There\'s no planner available for this course!',
                  style: setTextStyle(18, FontWeight.w600).copyWith(fontStyle: FontStyle.italic), textAlign: TextAlign.center,
                ),
              ):
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      color: appColorCream.withOpacity(.50),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                              visualDensity: const VisualDensity(horizontal: -4,vertical: -4),
                              onPressed: (){
                                if(coursePlanner.length>1) {
                                  if(coursePlanner.indexOf(currentPlanner!) > 0){
                                    currentPlanner = coursePlanner[coursePlanner.indexOf(currentPlanner!)-1];
                                  }
                                }
                                if(uniqueDays.isNotEmpty) {
                                  isSelected = uniqueDays[0];
                                }
                                getTopics();
                                if(uniqueDays.isNotEmpty) {
                                  tabController.index = 0;
                                }
                                setState(() {});
                              },
                              icon: const Icon(Icons.arrow_left_outlined,size: 40,)
                          ),
                          Text((currentPlanner?.id ?? '').toString(),style: setTextStyle(16, FontWeight.w600),),
                          IconButton(
                              visualDensity: const VisualDensity(horizontal: -4,vertical: -4),
                              onPressed: () {
                                if(coursePlanner.length>1) {
                                  if(coursePlanner.indexOf(currentPlanner!) < (coursePlanner.length -1)){
                                    currentPlanner = coursePlanner[coursePlanner.indexOf(currentPlanner!)+1];
                                  }
                                }
                                if(uniqueDays.isNotEmpty) {
                                  isSelected = uniqueDays[0];
                                }
                                getTopics();
                                if(uniqueDays.isNotEmpty) {
                                  tabController.index = 0;
                                }
                                setState(() {});
                              },
                              icon: const Icon(Icons.arrow_right_outlined, size: 40)
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: TabBar(
                        controller: tabController,
                        tabs: uniqueDays.map((day) {
                            // var tagItem = day;
                            return GestureDetector(
                              onTap: () {
                                isSelected = day;
                                getTopics();
                                tabController.index = uniqueDays.indexOf(day);
                                setState(() {});
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: isSelected != day
                                        ? Colors.white
                                        : appColorYellow,
                                    border: Border.all(color: appColorYellow, width: 1),
                                    borderRadius: BorderRadius.circular(20)
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                child: Text(
                                  'Day $day',
                                  style: setTextStyle(12, FontWeight.w600),
                                ),
                              ),
                            );
                          }).toList(),
                        onTap: (index) {
                          isSelected = uniqueDays[index];
                          getTopics();
                          setState(() {});
                        },
                        dividerColor: Colors.transparent,
                        indicator: const BoxDecoration(),
                        labelPadding: const EdgeInsets.all(0),
                        indicatorPadding: const EdgeInsets.all(0),
                      ),
                    ),
                    Flexible(
                      child: FutureBuilder(
                          future: lessonPlanOverview(context, course.id),
                          builder: (context, snapshot) {
                            if (snapshot.hasError || snapshot.data.toString() == 'error') {
                              return const Text('Failed to load related tags!');
                            } else if (!snapshot.hasData) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: getCircularProgressIndicator(),
                                ),
                              );
                            } else {
                              CourseOverviewModel? courseOverview;
                              if (snapshot.data.toString() != 'empty') {
                                courseOverview = snapshot.data;
                              }
                              return TabBarView(
                                  controller: tabController,
                                  children: uniqueDays.map((e) {
                                    int i, j;
                                    for (i = 0; i < details.length; i++) {
                                      for (j = i+1; j < details.length; j++) {
                                        if (details[j].dayOrder!.compareTo(details[i].dayOrder!) < 1) {
                                          var temp = details[j];
                                          details[j] = details[i];
                                          details[i] = temp;

                                        }
                                      }
                                    }
                                    return SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          if (courseOverview?.courseId?.id == courseDetails.id)
                                            GestureDetector(
                                              onTap: (){
                                                (courseOverview?.courseLevelCategories ?? []).removeWhere((element) => element.categoryId == null);
                                                nextScreen(context, CourseOverviewRelatedCourses(courseOverview?.courseLevelCategories ?? [], widget.course, 0));
                                              },
                                              child: const Padding(
                                                padding: EdgeInsets.only(left: 30, right: 10, top: 0),
                                                child: ImageIcon(
                                                  AssetImage('assets/icons/link.png'),
                                                  size: 15,
                                                ),
                                              ),
                                            ),
                                          vGap(10),
                                          details.isEmpty?
                                          Text('No subtopics found!', style: setTextStyle(16, FontWeight.w500)):
                                          ListView.builder(
                                            itemCount: details.length,
                                            shrinkWrap: true,
                                            physics: const NeverScrollableScrollPhysics(),
                                            padding: const EdgeInsets.symmetric(horizontal: 4),
                                            // physics: const NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              Details currentDetail = details[index];
                                              int stat = getButtonColor(index);
                                              // debugPrint('button color stat: $stat');
                                              return Padding(
                                                padding: const EdgeInsets.only(bottom: 20),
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
                                                      ]
                                                  ),
                                                  child: ExpandablePanel(
                                                      controller: expandableControllerList[index]..addListener(() {
                                                        setState(() {});
                                                      }),
                                                      theme: const ExpandableThemeData(
                                                          hasIcon: false,
                                                          useInkWell: false,
                                                          animationDuration: Duration(milliseconds: 200)),
                                                      header: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius: expandableControllerList[index].expanded
                                                              ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                                              : BorderRadius.circular(10),
                                                          color: appColorSeaBlueLight,
                                                        ),
                                                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                                        child: Row(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            Flexible(
                                                              child: Row(
                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                  Flexible(
                                                                    child: Row(
                                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                                      children: [
                                                                        Text(
                                                                          (currentDetail.topic?.topicName ?? ''),
                                                                          style: setTextStyle(16, FontWeight.w600),
                                                                        ),
                                                                        for (int i = 0; i < ((courseOverview?.topicLevel?.length) ?? 0); i++)
                                                                          if (courseOverview?.topicLevel?[i].topicId?.id == currentDetail.topic?.id)
                                                                            GestureDetector(
                                                                              onTap: (){
                                                                                (courseOverview?.topicLevel?[i].categories ?? []).removeWhere((element) => element.categoryId == null);
                                                                                nextScreen(context, CourseOverviewRelatedCourses(courseOverview?.topicLevel?[i].categories ?? [], widget.course, 0));
                                                                              },
                                                                              child: const Padding(
                                                                                padding: EdgeInsets.only(left: 30, right: 10, top: 0),
                                                                                child: ImageIcon(
                                                                                  AssetImage('assets/icons/link.png'),
                                                                                  size: 15,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  if(currentDetail.topic!.duration > 0)
                                                                    Text('${currentDetail.topic?.duration} ${(currentDetail.topic?.duration ?? 0) > 1? widget.courseCategory.topicAliasPlural: widget.courseCategory.topicAliasSingular}',style: setTextStyle(13, FontWeight.w500),),
                                                                  if(course.isPrePrimary == false)
                                                                    Padding(
                                                                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                                      child: GestureDetector(
                                                                        onTap: () async {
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
                                                                          await getGradesAndProgress(details[index].id);
                                                                          List filteredList = [];
                                                                          for (int ind = 0; ind < gradesList.length; ind++) {
                                                                            if (gradesList[ind].keys.first.gradeId ==
                                                                                widget.course.gradeId.id) {
                                                                              filteredList.add([
                                                                                gradesList[ind].keys.first.sectionName,
                                                                                gradesList[ind][gradesList[ind].keys.first] ==
                                                                                    CompleteStatus.complete,
                                                                                gradesList[ind].keys.first.id,
                                                                                getCompletionStatus(gradesList[ind][gradesList[ind].keys.first]),
                                                                              ]);
                                                                            }
                                                                          }
                                                                          popScreen(context);
                                                                          if(filteredList.isNotEmpty) {
                                                                            showClassCompletionBottomSheet(context, filteredList, currentDetail.id);
                                                                          } else {
                                                                            showNotFoundAlertDialog(context, 'You do not have access to any sections!', 1);
                                                                          }
                                                                        },
                                                                        child: Icon(
                                                                          Icons.check_circle,
                                                                          color: (stat == 0)?
                                                                          Colors.grey:
                                                                          (stat == 2? Colors.green: Colors.orange),
                                                                          size: 18,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  expandableControllerList[index].expanded ?
                                                                  const Icon(Icons.keyboard_arrow_up_rounded,) :
                                                                  const Icon(Icons.keyboard_arrow_down_rounded,),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      collapsed: Container(),
                                                      expanded: GestureDetector(
                                                        onTap: () {
                                                          // debugPrint('current detail ${jsonEncode(currentDetail)}');

                                                          nextScreen(
                                                              context,
                                                              ViewPlannerAllSubtopicsDayWise(
                                                                  course: course,
                                                                  details: details,
                                                                  selectedIndex: index,
                                                                  courseDetails: courseDetails,
                                                                  getStaffProgressByCourseCallback: callbackFunction
                                                              )
                                                          );


                                                          // SubTopicModel? passingSubtopic;
                                                          // for(var topic in courseDetails.topics) {
                                                          //   if(topic.id == currentDetail.topic?.id) {
                                                          //     for(var subtopic in (topic.subTopics)) {
                                                          //       if(subtopic.id == currentDetail.id) {
                                                          //         passingSubtopic = subtopic;
                                                          //         break;
                                                          //       }
                                                          //     }
                                                          //     if(passingSubtopic != null) {
                                                          //       break;
                                                          //     }
                                                          //   }
                                                          // }
                                                          // if(passingSubtopic != null) {
                                                          //   currentSubtopicId = passingSubtopic.id;
                                                          //   nextScreen(
                                                          //       context,
                                                          //       SubTopicDetails(
                                                          //           course,
                                                          //           currentDetail.topic?.topicName ?? '',
                                                          //           passingSubtopic, callbackFunction,
                                                          //           viewOnly: course.isPrePrimary ?? false,
                                                          //       )
                                                          //   );
                                                          // }
                                                        },
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(top:5, bottom: 5, left: 10, right: 10),
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            mainAxisSize: MainAxisSize.min,
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            children: [
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                  Flexible(
                                                                    child: SizedBox(
                                                                      width: double.maxFinite,
                                                                      child: Padding(
                                                                        padding: const EdgeInsets.symmetric(vertical: 5),
                                                                        child: Text(
                                                                          currentDetail.name?? '',
                                                                          style: setTextStyle(13, FontWeight.w500,),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  const Icon(Icons.chevron_right_rounded)
                                                                ],
                                                              ),
                                                              if(currentDetail.description != null)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 5),
                                                                  child: Text(
                                                                    currentDetail.description!,
                                                                    style: setTextStyle(11, FontWeight.w500,appColorBlack),
                                                                    maxLines: 2,
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              if(currentDetail.skills.isNotEmpty)
                                                                Row(
                                                                  children: [
                                                                    Text(
                                                                      'Skills',
                                                                      style: setTextStyle(13, FontWeight.w600,),
                                                                      overflow: TextOverflow.ellipsis,
                                                                    ),
                                                                    const SizedBox(width: 10),
                                                                    Expanded(
                                                                      child: SingleChildScrollView(
                                                                        scrollDirection: Axis.horizontal,
                                                                        child: Wrap(
                                                                            spacing: 8,
                                                                            children: (currentDetail.skills).map((skill) {
                                                                              return skill.status != 'Active'?
                                                                              const SizedBox.shrink():
                                                                              Tooltip(
                                                                                message: skill.name,
                                                                                triggerMode: TooltipTriggerMode.tap,
                                                                                child: Container(
                                                                                  height: 40,
                                                                                  decoration: BoxDecoration(
                                                                                      shape: BoxShape.circle,
                                                                                      color: getColorFromHexString(skill.colorCode)
                                                                                  ),
                                                                                  padding: const EdgeInsets.all(5),
                                                                                  child: Image.network(
                                                                                      ((skill.fileName ?? '').contains('s3') && skill.fileName != null)?
                                                                                      skill.fileName!:
                                                                                      Constants.capricsUploadsAPI + (skill.fileName ?? ''),
                                                                                      fit: BoxFit.fill
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            }).toList()),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              if(currentDetail.methodologies.isNotEmpty)
                                                                Row(
                                                                  children: [
                                                                    Text(
                                                                      'Multiple Intelligence',
                                                                      style: setTextStyle(13, FontWeight.w600,),
                                                                      overflow: TextOverflow.ellipsis,
                                                                    ),
                                                                    const SizedBox(width: 10),
                                                                    Expanded(
                                                                      child: SingleChildScrollView(
                                                                        scrollDirection: Axis.horizontal,
                                                                        child: Wrap(
                                                                            spacing: 8,
                                                                            children: (currentDetail.methodologies).map((methodology) {
                                                                              return methodology.status != 'Active'?
                                                                              const SizedBox.shrink():
                                                                              Tooltip(
                                                                                message: methodology.name,
                                                                                triggerMode: TooltipTriggerMode.tap,
                                                                                child: Container(
                                                                                  height: 40,
                                                                                  decoration: BoxDecoration(
                                                                                      shape: BoxShape.circle,
                                                                                      color: getColorFromHexString(methodology.colorCode)
                                                                                  ),
                                                                                  clipBehavior: Clip.hardEdge,
                                                                                  padding: const EdgeInsets.all(5),
                                                                                  child: Image.network(
                                                                                      methodology.fileName.contains('s3')?
                                                                                      methodology.fileName:
                                                                                      Constants.capricsUploadsAPI + methodology.fileName,
                                                                                      fit: BoxFit.fill
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            }).toList()),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              for (int i = 0; i < ((courseOverview?.subtopicLevel?.length) ?? 0); i++)
                                                                if (courseOverview?.subtopicLevel?[i].subTopicId?.id == currentDetail.id)
                                                                  Column(
                                                                    children: [
                                                                      const SizedBox(height: 8),
                                                                      SingleChildScrollView(
                                                                        scrollDirection: Axis.horizontal,
                                                                        child: Wrap(
                                                                            spacing: 8,
                                                                            children: courseOverview?.subtopicLevel?[i].categories?.map((e) => GestureDetector(
                                                                              onTap: () {
                                                                                int index = courseOverview?.subtopicLevel?[i].categories?.indexOf(e) ?? 0;
                                                                                nextScreen(context, CourseOverviewRelatedCourses(courseOverview!.subtopicLevel![i].categories!, course, index));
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
                                                                                      child: ClipRRect(borderRadius: BorderRadius.circular(100), child: Image.network(Constants.capricsUploadsAPI + (e.categoryId?.logo ?? ''))),
                                                                                    ),
                                                                                    const SizedBox(width: 4),
                                                                                    Flexible(
                                                                                      child: Text(
                                                                                        '${e.courses!.length} ${e.courses!.length > 1 ? e.categoryId!.topicAliasPlural : e.categoryId!.topicAliasSingular}',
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
                                                            ],
                                                          ),
                                                        ),
                                                      )
                                                  ),
                                                ),
                                              );
                                            },
                                          )
                                        ],
                                      ),
                                    );
                                  }).toList()
                              );
                            }
                          }
                      ),
                    ),



                  ],
                ),
              )
            ],
          ),
        ),
      ):
      Center(child: getCircularProgressIndicator()),
    );
  }

  showClassCompletionBottomSheet(context, List classes, subtopicId) {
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
                    const SizedBox(height: 15),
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
                          for (int i = 0; i < classes.length; i++)
                            Row(
                              children: [
                                Checkbox(
                                    value: classes[i][1],
                                    activeColor: appColorYellow,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: const VisualDensity(horizontal: -4.0),
                                    onChanged: (val) {
                                      setState(() {
                                        classes[i][1] = val!;
                                      });
                                    }),
                                const SizedBox(width: 10),
                                Text(
                                  classes[i][0],
                                  style: setTextStyle(17, FontWeight.w400),
                                )
                              ],
                            )
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    bottomSheetsButton(context, 'Save', () async {
                      // debugPrint('ffffilteredList $classes // ${widget.subtopicId}');
                      setState(() {
                        isSaving = true;
                      });
                      for (int i = 0; i < classes.length; i++) {
                        if (classes[i][1]) {
                          await deleteStaffProgress(
                              classes[i][2], null, null, subtopicId);
                          await createStaffProgress(classes[i][2], null, null,
                              subtopicId, "completed");
                        } else if(classes[i][3] != 1){
                          await deleteStaffProgress(classes[i][2], null,
                              null, subtopicId);
                        }
                      }
                      getMarkedCompleted();
                      getGradesAndProgress(subtopicId);
                      setState(() {
                        isSaving = false;
                      });
                      Navigator.pop(context, classes);
                    }, tapped: isSaving),
                    const SizedBox(height: 20),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
