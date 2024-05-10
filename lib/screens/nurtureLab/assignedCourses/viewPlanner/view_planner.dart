import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/viewPlannerModels/course_planner.dart';
import 'package:caprics/models/viewPlannerModels/course_planner_update_progress.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/viewPlanner/daily_activities.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/viewPlanner/daily_planner.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/viewPlanner/planner_update_progress_get_create_delete.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/viewPlanner/get_all_courses_view_planner.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/viewPlanner/planner_update_progress_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/not_found_alert_dialog.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:provider/provider.dart';

class ViewPlanner extends StatefulWidget {
  final List<CourseCategoryModel> categories;
  final List<CourseModel> courses;
  const ViewPlanner({
    super.key,
    required this.courses,
    required this.categories
  });

  @override
  State<ViewPlanner> createState() => _ViewPlannerState();
}

class _ViewPlannerState extends State<ViewPlanner> with SingleTickerProviderStateMixin {

  int currentIndex = 0, selectedIndex = 0;
  List<ExpandableController> expandableControllerList = [];
  List<String>? selectedGrade;
  CourseModel? selectedCourse;
  List<String> uniqueGradeIds = [];
  late List<GradeModel> grades;
  List<GradeModel> accessibleSections = [];
  List<List<String>> gradeList = [];
  bool gradesFetched =false, subjectsFetched = false;
  List completionStatus= [];
  double completionProgressPercentage = 0;
  double animationsHeight = 0;
  bool isVisible = false, found = false, dataFetched = false, saveTapped = false, isScrolling = false, isExpanded = false;
  List<CoursePlannerModel> coursePlanner = [];
  List<CourseModel> courses = [], filteredCourses = [], dropdownFilteredCourses = [];
  late PlannerUpdateProgressProvider provider;
  String courseOutcome = '';

  ScrollController scrollController = ScrollController();
  List<ScrollController> scrollControllers = [];
  bool isVerticalScrolling = false;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<PlannerUpdateProgressProvider>(context, listen: false);
    provider.getPlannerUpdateProgress();

    getAllCoursesViewPlanner().then((value) {
      if(value != 'failed') {
        coursePlanner = value;
        for(CourseModel course in (widget.courses)) {
          found = false;
          for(CoursePlannerModel planner in value) {
            if(planner.courseId == course.id  && (course.isPrePrimary ?? false)) {
              found = true;
              break;
            }
          }
          if(found){
            courses.add(course);
            scrollControllers.add(ScrollController());
          }
        }
        filteredCourses = courses;
        dropdownFilteredCourses = courses;
        for(CourseModel course in courses) {
          if(!uniqueGradeIds.contains(course.gradeId.id)){
            gradeList.add([course.gradeId.name, course.gradeId.id]);
            uniqueGradeIds.add(course.gradeId.id);
          }
        }

        if(courses.isEmpty) {
          showSnackbar(context, 'No planner found for assigned courses!');
          popScreen(context);
        } else {
          getCourseProgress();
          getAccessibleSections();
          dataFetched = true;
          if(mounted) {
            setState(() {});
          }
        }
        // courseOutcome = (filteredCourses[currentIndex].outcome.isNotEmpty && filteredCourses[currentIndex].outcome.length>150)? filteredCourses[currentIndex].outcome.substring(0, 150): filteredCourses[currentIndex].outcome;

      } else {
        showSnackbar(context, 'Failed to load view planner!');
        popScreen(context);
      }
    });

    getGrades().then((value) {
      grades = value;
      gradesFetched = true;
      // for(var grade in grades) {
      //   if(!uniqueGradeIds.contains(grade.gradeId)) {
      //     gradeList.add([grade.gradeName, grade.gradeId]);
      //     uniqueGradeIds.add(grade.gradeId);
      //   }
      // }
      if(mounted) {
        setState(() {}
        );
      }
    });
  }

  getCourseProgress() async {
    CourseProgressDetailsProvider courseProgressDetailsModel = Provider.of<CourseProgressDetailsProvider>(context, listen: false);
    await courseProgressDetailsModel.addCourses([filteredCourses[currentIndex]]);
    await courseProgressDetailsModel.getProgressOfCourse();
  }

  Future getAccessibleSections() async {
    // debugPrint('in getAccessibleSections');
    accessibleSections = [];
    await getGrades().then((value) {
      grades = value;
      for(var grade in grades) {
        for(Map<String, SectionAccessModel> ele in Constants.sections) {
          if(ele.keys.first == filteredCourses[currentIndex].bundleId && ele.values.first.sectionId?.id == grade.id &&
              (ele.values.first.updateProgress ?? false)) {
            accessibleSections.add(grade);
            break;
          }
        }
      }
      // debugPrint('accessibleSections: $accessibleSections');
      if(mounted) {
        setState(() {});
      }
    });
  }

  getGradeName(gradeId) {
    for(var grade in grades) {
      if(grade.gradeId.toString() == gradeId) {
        return grade.gradeName;
      }
    }
    return 'Grade-Name';
  }

  getPlannerCompletionProgress(List<CoursePlannerUpdateProgressModel> updateProgress) {
    int totalSubjectWeightage = 0, totalCompletedDescriptionsWeightage = 0;
    completionStatus= [];
    completionProgressPercentage = 0;
    if(filteredCourses.isNotEmpty) {
      for(var planner in coursePlanner) {
        if(planner.courseId == filteredCourses[currentIndex].id) {
          if(planner.descriptions != null || (planner.descriptions?.isNotEmpty ?? false)) {
            List description = [];
            for(Descriptions desc in (planner.descriptions?? [])) {
              bool found = false; List grade = [];
              for(GradeModel section in accessibleSections) {
                found = false;
                for(var progress in updateProgress) {
                  if(progress.descriptionId == desc.id && section.id == progress.sectionId) {
                    found = true;
                    break;
                  }
                }
                if(found) {
                  totalCompletedDescriptionsWeightage += ((desc.weightage ?? 0)*(planner.subjectWeightage ?? 0));
                  grade.add(1);
                } else {
                  grade.add(0);
                }
              }
              description.add(grade);
            }
            completionStatus.add(description);
          }
          if(planner.subjectWeightage != null) {
            totalSubjectWeightage += (planner.subjectWeightage as int);
          }
        }
      }
      if(totalSubjectWeightage !=0 && accessibleSections.isNotEmpty) {
        completionProgressPercentage = totalCompletedDescriptionsWeightage/(totalSubjectWeightage*accessibleSections.length);
      }
    }

    // debugPrint('total weightage: $totalSubjectWeightage');
    // debugPrint('total weightage completed: $totalCompletedDescriptionsWeightage');
    // debugPrint('total weightage percent: $completionProgressPercentage');
    // debugPrint('completion status: $completionStatus');
  }

  getCompletionStatusForCourse() {
    int sum =0, totalDescription = 0;
    for(int i=0; i<completionStatus.length; i++) {
      for(int j=0; j< completionStatus[i].length; j++) {
        for(int k=0; k< completionStatus[i][j].length; k++) {
          sum += (completionStatus[i][j][k] as int);
          totalDescription++;
        }
      }
    }
    if(sum == 0) {
      return 0;
    } else if (sum == totalDescription) {
      return 2;
    } else {
      return 1;
    }
  }

  getCompletionStatusForSubject(subjectIndex) {
    int sum =0;
    if(subjectIndex < completionStatus.length) {
      for(int i=0; i< completionStatus[subjectIndex].length; i++) {
        int stat = getCompletionStatusForDescription(subjectIndex, i);
        sum += stat;
      }
      if((sum == (completionStatus[subjectIndex].length)*2) && accessibleSections.isNotEmpty) {
        return 2;
      } else if(sum == 0) {
        return 0;
      } else {
        return 1;
      }
    }
    return 0;
  }

  getCompletionStatusForDescription(subjectIndex, descIndex) {
    int sum = 0;
    if(subjectIndex < completionStatus.length) {
      if(descIndex < completionStatus[subjectIndex].length) {
        for(int i=0; i< accessibleSections.length; i++) {
          sum = sum + (completionStatus[subjectIndex][descIndex][i] as int);
        }
        if(sum == accessibleSections.length && accessibleSections.isNotEmpty) {
          return 2;
        }
        else if(sum == 0) {
          return 0;
        }
        else {
          return 1;
        }
      }
    }
    return 0;
  }

  filterCourses() {
    filteredCourses = []; currentIndex = 0; scrollControllers = []; dropdownFilteredCourses = [];
    if(selectedGrade != null) {
      for(var course in courses) {
        if(course.gradeId.id == selectedGrade?[1]) {
          dropdownFilteredCourses.add(course);
        }
      }
    } else {
      dropdownFilteredCourses = courses;
    }

    for(var course in courses) {
      if((course.gradeId.id == selectedGrade?[1] || selectedGrade == null) &&
          (course == selectedCourse || selectedCourse == null)) {
        filteredCourses.add(course);
        scrollControllers.add(ScrollController());
      }
    }
    if(filteredCourses.isNotEmpty)
    {
      getCourseProgress();
      getAccessibleSections();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
   var height = MediaQuery.of(context).size.height;
    return Consumer<PlannerUpdateProgressProvider>(
      builder: (context, plannerProgress, _) {
        getPlannerCompletionProgress(plannerProgress.updateProgress);
        return Scaffold(
            backgroundColor: Colors.white,
            appBar: getBackButtonAppBar (
              context, 'View Planner',
              filter: true,
              filterFunction: filterFunction,
            ),
            body: SafeArea(
              child: dataFetched?
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 5),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 100),
                      height: animationsHeight,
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
                                    border: Border.all(color: appColorYellow, width: 1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                              ),
                              iconStyleData: const IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down_rounded)
                              ),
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
                                selectedCourse = null;
                                filterCourses();
                                // setState(() {});
                              },
                            ),
                          ),
                          const Expanded(flex: 1, child: SizedBox()),
                          Expanded(
                            flex: 12,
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
                              iconStyleData: const IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down_rounded)),
                              dropdownStyleData: DropdownStyleData(
                                  maxHeight: 200,
                                  scrollbarTheme: ScrollbarThemeData(
                                      thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                                  )
                              ),
                              menuItemStyleData: const MenuItemStyleData(height: 50),
                              hint: Text(
                                '-- select --',
                                style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                              ),
                              items: dropdownFilteredCourses.map((course) {
                                return DropdownMenuItem(
                                    value: course,
                                    child: Text(
                                      course.name,
                                      style: setTextStyle(14.0, FontWeight.w400),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ));
                              }).toList(),
                              onChanged: (item) {
                                selectedCourse = item as CourseModel;
                                selectedIndex = courses.indexOf(item);
                                filterCourses();
                                // setState(() {});
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CarouselSlider.builder(
                            itemCount: filteredCourses.isNotEmpty? filteredCourses.length: 1,
                            itemBuilder: (context, index, ind) {
                              var courseItem;
                              List<CoursePlannerModel> subjectsInPlanner = [];
                              int courseCompletionStat = 0;
                              if(filteredCourses.isNotEmpty) {
                                courseItem = filteredCourses[index];

                                for(var planner in coursePlanner) {
                                  if(planner.courseId == filteredCourses[index].id) {

                                    subjectsInPlanner.add(planner);
                                    expandableControllerList.add(ExpandableController());
                                  }
                                }
                                courseCompletionStat = getCompletionStatusForCourse();
                                courseOutcome = (filteredCourses[index].outcome.isNotEmpty && filteredCourses[index].outcome.length>150)? filteredCourses[index].outcome.substring(0, 150): filteredCourses[index].outcome;
                                scrollController = scrollControllers[index];
                              }

                              return filteredCourses.isNotEmpty?
                              Padding(
                                padding: const EdgeInsets.only(left: 2,right: 2,top: 10,bottom: 10),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(.30),
                                        spreadRadius: 5,
                                        blurRadius: 7,
                                        offset: const Offset(0, 0),
                                      ),
                                    ],
                                  ),
                                  child: SingleChildScrollView(
                                    controller: scrollController..addListener(() {
                                      // debugPrint('in vertical');
                                      isVerticalScrolling = true;
                                    }),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            SizedBox(
                                              height: MediaQuery.of(context).size.height*.15,
                                              width: double.infinity,
                                              child: ClipRRect(
                                                borderRadius: const BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10)),
                                                child: courseItem.fileName.contains('s3')?
                                                Image.network((courseItem.fileName), fit: BoxFit.cover):
                                                Image.network(Constants.capricsUploadsAPI + (courseItem.fileName), fit: BoxFit.cover),
                                              ),
                                            ),
                                            SizedBox(
                                                height: MediaQuery.of(context).size.height*.15,
                                                width: double.infinity,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: appColorBlack.withOpacity(.40),
                                                    borderRadius: const BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10)),
                                                  ),
                                                )
                                            ),
                                            if(gradesFetched)
                                              Positioned(
                                                top: 10,
                                                left: 10,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(40),
                                                      color: appColorYellow
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                    child: Text(
                                                      getGradeName(courseItem.gradeId.id),
                                                      style: setTextStyle(10, FontWeight.w500),
                                                    ),
                                                  ),
                                                ),
                                              ) ,
                                            Positioned(
                                              child: Column(
                                                children: [
                                                  Padding(
                                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                    child: Text(
                                                      courseItem.name,
                                                      style: setTextStyle(14, FontWeight.w600, Colors.white),
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment: Alignment.topCenter,
                                                    child: Text(
                                                      '${((completionProgressPercentage)).toInt()} %',
                                                      style: setTextStyle(12, FontWeight.w500,Colors.white),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
                                                    child: ClipRRect(
                                                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                                                      child: LinearProgressIndicator(
                                                        value: completionProgressPercentage/100,
                                                        minHeight: 6,
                                                        valueColor: AlwaysStoppedAnimation<Color>(appColorGreen),
                                                        backgroundColor: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        isScrolling?
                                        Center(child: Padding(
                                          padding: const EdgeInsets.only(top: 100),
                                          child: getCircularProgressIndicator(),
                                        )):
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  IconButton(
                                                    onPressed: () async {
                                                      if(accessibleSections.isNotEmpty) {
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
                                                        List descriptionIds = [];
                                                        for(var subject in subjectsInPlanner) {
                                                          for(var description in (subject.descriptions ?? [])) {
                                                            descriptionIds.add(description.id);
                                                          }
                                                        }
                                                        List subjectPlannerIds = [];
                                                        for(var subject in subjectsInPlanner) {
                                                          subjectPlannerIds.add(subject.id);
                                                        }
                                                        List filteredList = [];
                                                        await getSectionsFilteredList(plannerProgress.updateProgress, subjectsInPlanner).then((list) {
                                                          filteredList = list;
                                                        });
                                                        // setState(() {});
                                                        popScreen(context);
                                                        showMarkCompleteBottomSheet(plannerProgress.updateProgress, filteredList);
                                                      }
                                                      else {
                                                        showNotFoundAlertDialog(context, 'You do not have access to any section to mark progress!', 1);
                                                      }
                                                    },
                                                    visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                                                    padding: const EdgeInsets.all(0),
                                                    icon: Icon(
                                                      Icons.check_circle,
                                                      color: courseCompletionStat == 0? Colors.grey: (courseCompletionStat == 2? Colors.green: Colors.orange),
                                                      size: 20,),
                                                  ),
                                                ],
                                              ),
                                              if(filteredCourses[index].outcome.isNotEmpty)
                                                Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.end,
                                                      children: [
                                                        HtmlWidget(
                                                          html_parser.parse(
                                                              (isExpanded || filteredCourses[index].outcome.length <= 150)? filteredCourses[index].outcome: filteredCourses[index].outcome.substring(0, 150)
                                                          ).outerHtml,
                                                          textStyle: const TextStyle(
                                                              fontFamily: 'Poppins'
                                                          ),
                                                        ),
                                                        if(filteredCourses[index].outcome.length > 150)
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
                                                ),
                                              const SizedBox(height: 5),
                                              ListView.builder(
                                                itemCount: subjectsInPlanner.length,
                                                shrinkWrap: true,
                                                physics: const NeverScrollableScrollPhysics(),
                                                itemBuilder: (context, subjectIndex) {
                                                  var subjectInPlanner = subjectsInPlanner[subjectIndex];
                                                  int subjectStat = getCompletionStatusForSubject(subjectIndex);
                                                  // // debugPrint('Subject stat: $subjectStat');
                                                  return Padding(
                                                    padding: const EdgeInsets.only(top: 10, bottom: 10, left: 0, right: 0),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(10),
                                                          color: appColorSeaBlueLight.withOpacity(.78),
                                                          boxShadow: [
                                                            BoxShadow(
                                                                color: Colors.grey.withOpacity(0.5),
                                                                offset: const Offset(0, 1),
                                                                blurRadius: 4,
                                                                spreadRadius: 0.5
                                                            )
                                                          ]
                                                      ),
                                                      child: ExpandablePanel(
                                                          controller: expandableControllerList[subjectIndex]..addListener(() {
                                                            setState(() {});
                                                          }),
                                                          theme: const ExpandableThemeData(
                                                              hasIcon: false,
                                                              useInkWell: false,
                                                              animationDuration: Duration(milliseconds: 200)),
                                                          header: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: expandableControllerList[subjectIndex].expanded
                                                                  ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                                                  : BorderRadius.circular(10),
                                                              color: subjectInPlanner.subjectId?.colorCode == null? Colors.white:
                                                              getColorFromHexString(subjectInPlanner.subjectId?.colorCode),
                                                            ),
                                                            child: Padding(
                                                              padding: const EdgeInsets.only(top: 5,bottom: 5,right: 10,left: 10),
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
                                                                            crossAxisAlignment: CrossAxisAlignment.center,
                                                                            children: [
                                                                              SizedBox(
                                                                                width:  50,
                                                                                height: 45,
                                                                                child: ClipRRect(
                                                                                    borderRadius: BorderRadius.circular(8),
                                                                                    child: subjectInPlanner.subjectId == null?
                                                                                    Image.asset('assets/images/media1.png' ,fit: BoxFit.cover,):
                                                                                    Image.network(
                                                                                      (subjectInPlanner.subjectId?.icon ?? '').contains('s3')?
                                                                                      (subjectInPlanner.subjectId?.icon ?? ''):
                                                                                      Constants.capricsUploadsAPI + (subjectInPlanner.subjectId?.icon ?? ''),
                                                                                      fit: BoxFit.cover,)
                                                                                ),
                                                                              ),
                                                                              const SizedBox(width: 15,),
                                                                              Text(
                                                                                subjectInPlanner.subjectId?.name ?? 'Subject Name',
                                                                                style: setTextStyle(14, FontWeight.w600),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                        IconButton(
                                                                          onPressed:  () async {
                                                                            if(accessibleSections.isNotEmpty) {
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
                                                                              List descriptionIds = [];
                                                                              for(var description in (subjectInPlanner.descriptions ?? [])) {
                                                                                descriptionIds.add(description.id);
                                                                              }
                                                                              List filteredList = [];
                                                                              await getSectionsFilteredList(plannerProgress.updateProgress, [subjectInPlanner]).then((list) {
                                                                                filteredList = list;
                                                                              });
                                                                              // await getSectionsFilteredList(plannerProgress.updateProgress, subjectInPlanner.id, descriptionIds).then((list) {
                                                                              //   filteredList = list;
                                                                              // });
                                                                              // setState(() {});
                                                                              popScreen(context);
                                                                              // debugPrint('filtered List 0: $filteredList');
                                                                              showMarkCompleteBottomSheet(plannerProgress.updateProgress, filteredList);
                                                                            }
                                                                            else {
                                                                              showNotFoundAlertDialog(context, 'You do not have access to any section to mark progress!', 1);
                                                                            }
                                                                          },
                                                                          visualDensity: const VisualDensity(vertical: -4, horizontal: -4),
                                                                          padding: const EdgeInsets.all(0),
                                                                          icon: Icon(
                                                                            Icons.check_circle,
                                                                            size: 18,
                                                                            color: (accessibleSections.isEmpty || subjectStat == 0)? Colors.grey: (subjectStat == 2? Colors.green: Colors.orange),
                                                                          ),
                                                                        ),
                                                                        expandableControllerList[subjectIndex].expanded
                                                                            ? const Icon(Icons.keyboard_arrow_up_rounded,)
                                                                            : const Icon(Icons.keyboard_arrow_down_rounded,),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          collapsed: Container(),
                                                          expanded: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
                                                              color: subjectInPlanner.subjectId?.colorCode == null? Colors.white
                                                                  :getColorFromHexString(subjectInPlanner.subjectId?.colorCode).withOpacity(0.5),
                                                            ),
                                                            child: Padding(
                                                              padding: const EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                                                              child: ListView.builder(
                                                                itemCount: subjectInPlanner.descriptions?.length,
                                                                shrinkWrap: true,
                                                                physics: const NeverScrollableScrollPhysics(),
                                                                itemBuilder: (context, index) {
                                                                  final description = subjectInPlanner.descriptions?[index];
                                                                  int status = getCompletionStatusForDescription(subjectIndex, index);
                                                                  return Row(
                                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                    children: [
                                                                      Flexible(
                                                                          child: HtmlWidget(
                                                                            html_parser.parse(
                                                                                description?.text).outerHtml,
                                                                            textStyle: const TextStyle(
                                                                                fontFamily: 'Poppins',
                                                                                fontSize: 12
                                                                            ),
                                                                            // HtmlUnescape().convert(jsonDecode(page.content)['html']),
                                                                          )
                                                                      ),
                                                                      const SizedBox(width: 10,),
                                                                      IconButton(
                                                                        onPressed: () async {
                                                                          if(accessibleSections.isNotEmpty) {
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
                                                                            List filteredList = [];
                                                                            var tempPlanner = subjectInPlanner.toJson();
                                                                            List tempDesc = subjectInPlanner.toJson()['descriptions'];
                                                                            tempDesc.removeWhere((element) => element['_id'] != description?.id);
                                                                            tempPlanner['descriptions'] = tempDesc;
                                                                            CoursePlannerModel planner = CoursePlannerModel.fromJson(tempPlanner);

                                                                            await getSectionsFilteredList(plannerProgress.updateProgress, [planner]).then((list) {
                                                                              filteredList = list;
                                                                            });
                                                                            popScreen(context);
                                                                            showMarkCompleteBottomSheet(plannerProgress.updateProgress, filteredList);
                                                                          }
                                                                          else {
                                                                            showNotFoundAlertDialog(context, 'You do not have access to any section to mark progress!', 1);
                                                                          }
                                                                        },
                                                                        visualDensity: const VisualDensity(vertical: -4, horizontal: -4),
                                                                        padding: const EdgeInsets.all(0),
                                                                        icon: Icon(
                                                                          Icons.check_circle,
                                                                          size: 18,
                                                                          color: (accessibleSections.isEmpty || (status == 0))? Colors.grey: (status == 2? Colors.green: Colors.orange),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          )
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                              const SizedBox(height: 10),
                                              GestureDetector(
                                                onTap: () {
                                                  nextScreen(context, DailyActivities(courseId: filteredCourses[index].id));
                                                },
                                                child: Container(
                                                    decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: appColorYellow.withOpacity(0.2)
                                                    ),
                                                    padding: const EdgeInsets.all(10),
                                                    child: ImageIcon(
                                                      const AssetImage('assets/icons/knowledge.png'),
                                                      color: appColorYellow,
                                                      size: 40,
                                                    )),
                                              ),
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                  ),
                                ),
                              ):
                              const Padding(
                                padding: EdgeInsets.all(15),
                                child: Text('No courses found!'),
                              );
                            },
                            options: CarouselOptions(
                                initialPage: selectedIndex,
                                height: animationsHeight == 0 ? height * 0.78 : height * 0.725,
                                viewportFraction: 1.0,
                                enableInfiniteScroll: false,
                                onPageChanged: (index , reason) {
                                  isVerticalScrolling = false;
                                  currentIndex = index;
                                },
                                onScrolled: (value) {
                                  isScrolling = true;
                                  if(value != null) {
                                    if((value % 1) == 0) {
                                      isScrolling = false;
                                      // debugPrint('value!@# $value $currentIndex');
                                      if(!isVerticalScrolling) {
                                        getAccessibleSections();
                                        getCourseProgress();
                                        setState(() {});
                                      }
                                    }
                                  }
                                }
                            )
                        ),
                        if(filteredCourses.isNotEmpty)
                          Wrap(
                            spacing: 5,
                            runSpacing: 5,
                            alignment: WrapAlignment.center,
                            children: filteredCourses.map((e) => Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: filteredCourses.indexOf(e) == currentIndex? appColorYellow: Colors.grey.withOpacity(0.5)
                              ),
                              height: 8, width: 8,
                            )
                            ).toList(),
                          ),
                        const SizedBox(height: 5)
                      ],
                    ),
                  ],
                ),
              ):
              Center(
                child: getCircularProgressIndicator(),
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            floatingActionButton: filteredCourses.isNotEmpty?
            Padding(
              padding: const EdgeInsets.only(top:10,bottom: 10,left: 40,right: 40),
              child:  yellowRoundedButton(() {
                CourseCategoryModel? categoryModel;
                for(var category in widget.categories) {
                  if(category.id == filteredCourses[currentIndex].courseCategoryId) {
                    categoryModel = category;
                  }
                }
                // debugPrint('!@# course id: ${filteredCourses[currentIndex].id} // ${filteredCourses[currentIndex].name}');
                nextScreen(context, DailyPlanner(
                  course: filteredCourses[currentIndex],
                  courses: filteredCourses,
                  courseCategory: categoryModel!,
                ));
              },'View Planner'),
            ):
            const SizedBox.shrink()
        );
      },
    );
  }

  Future getSectionsFilteredList(updateProgress, List<CoursePlannerModel> subjectsInPlanner) async {
    List filteredList = [];
    bool found = false/*, found2 = false, found3 = false, found4 =false*/;
    for(var section in accessibleSections) {
      for(var planner in subjectsInPlanner) {
        // found2 = true;
        for(var description in (planner.descriptions ?? [])) {
          found = false;
          for(var item in updateProgress) {
            if(item.coursePlannerId == planner.id &&
                item.descriptionId == description.id &&
                item.sectionId == section.id) {
              found = true;
              break;
            }
          }
          if(!found) {
            break;
          }
        }
        if(!found) {
          break;
        }
      }
      if(!found) {
        filteredList.add([subjectsInPlanner, section.id, false]);
      } else {
        filteredList.add([subjectsInPlanner, section.id, true]);
      }
    }
    return filteredList;
  }


  showMarkCompleteBottomSheet(updateProgress, filteredList) {
    // // debugPrint('filtered list: $filteredList');
    showModalBottomSheet(
        context: context,
        builder: (context) => StatefulBuilder(
            builder: (context, setState) {
              return SizedBox(
                width: double.maxFinite,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Positioned(
                        top: -35, right: 15,
                        child: Icon(Icons.close, size: 35,)
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            IconButton(
                                onPressed: () {
                                  popScreen(context);
                                },
                                icon: SvgPicture.asset(
                                  'assets/icons/backArrow.svg',
                                  height: 18,
                                )
                            ),
                            Text(
                              'Mark Complete',
                              style: setTextStyle(19, FontWeight.w600),
                            )
                          ],
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: ListView.builder(
                              itemCount: filteredList.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return Row(
                                  children: [
                                    Checkbox(
                                      value: filteredList[index][2],
                                      activeColor: appColorYellow,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      visualDensity: const VisualDensity(horizontal: -4.0),
                                      onChanged: (val) {
                                        setState(() {
                                          filteredList[index][2] = val!;
                                        });
                                        // // debugPrint('on change: $filteredList');
                                      },
                                    ),
                                    Text(accessibleSections[index].sectionName),
                                  ],
                                );
                              }
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10, bottom: 20),
                          child: bottomSheetsButton(context, 'Save', () async {
                            setState(() {saveTapped = true;});
                            bool found = false;
                            for(var section in filteredList) {
                              for(CoursePlannerModel planner in section[0]) {
                                for(Descriptions description in (planner.descriptions ?? [])) {
                                  found = false;
                                  if(updateProgress.isNotEmpty) {
                                    for(CoursePlannerUpdateProgressModel item in updateProgress) {
                                      if(item.coursePlannerId == planner.id &&
                                          item.descriptionId == description.id &&
                                          item.sectionId == section[1] && !section[2]) {
                                        await deleteCoursePlannerProgressComplete(context, item.id).then((value) {
                                          if(value) {
                                            // popScreen(context);
                                          } else {
                                            showSnackbar(context, 'Failed to update completion progress!');
                                          }
                                        });
                                      }
                                      else if(section[2]) {
                                        if(item.coursePlannerId == planner.id &&
                                            item.descriptionId == description.id &&
                                            item.sectionId == section[1]) {
                                          found = true;
                                        }
                                      }
                                      else {
                                        // debugPrint('###in 4');
                                      }
                                    }
                                    if(!found && section[2]) {
                                      await markCoursePlannerProgressComplete(
                                          context, planner.id, description.id, section[1]);
                                    }
                                  }
                                  else if(section[2]){
                                    await markCoursePlannerProgressComplete(
                                        context, planner.id, description.id, section[1]);
                                  }

                                }
                              }
                            }
                            setState(() {saveTapped = false;});
                            popScreen(context);
                          }, tapped: saveTapped),
                        )
                      ],
                    ),
                  ],
                ),
              );
            }
        )
    );
  }

  filterFunction(){
    animationsHeight = (animationsHeight == 50 ? 0: 50) ;
    setState(() {
    });
  }

}
