import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/viewPlannerModels/course_planner.dart';
import 'package:caprics/models/viewPlannerModels/course_planner_update_progress.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/viewPlanner/daily_planner.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/viewPlanner/planner_update_progress_get_create_delete.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/viewPlanner/get_all_courses_view_planner.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/viewPlanner/planner_update_progress_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:provider/provider.dart';

class ViewPlanner extends StatefulWidget {
  final List<CourseModel> courses;
  const ViewPlanner({
    super.key,
    required this.courses,
  });

  @override
  State<ViewPlanner> createState() => _ViewPlannerState();
}

class _ViewPlannerState extends State<ViewPlanner> with SingleTickerProviderStateMixin {

  int currentIndex = 0, selectedIndex = 0;

  List<ExpandableController> expandableControllerList = [];
  List<String>? selectedGrade, selectedSubject, selectedClass;
  List<String> uniqueGradeIds = [], uniqueSubjectIds = [], classNameId=[];
  late List<GradeModel> grades;
  List<GradeModel> accessibleSections = [];
  List<List<String>> gradeList = [], subjectList = [], courseNameList=[];
  bool gradesFetched =false, subjectsFetched = false;
  List completionStatus= [];

  final double _currentSliderValue = 50;
  double animationsHeight = 0;
  bool isVisible = false, found = false, dataFetched = false, saveTapped = false;
  List<CoursePlannerModel> coursePlanner = [];
  List<CourseModel> courses = [];
  late PlannerUpdateProgressProvider provider;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<PlannerUpdateProgressProvider>(context, listen: false);
    provider.getPlannerUpdateProgress();


    // getAllCoursePlannerUpdateProgress();
    getAllCoursesViewPlanner().then((value) {
      if(value != 'failed') {
        coursePlanner = value;
        for(CourseModel course in (widget.courses)) {
          found = false;
          for(CoursePlannerModel planner in value) {
            if(planner.courseId == course.id) {
              found = true;
              break;
            }
          }
          if(found){
            courses.add(course);
          }
        }
        getAccessibleSections();
        debugPrint('response of get all course planner: $value');
        debugPrint('response of get all course planner: $courses');
        // getPlannerCompletionProgress();
        dataFetched = true;
        setState(() {});
      } else {
        showSnackbar(context, 'Failed to load view planner!');
        popScreen(context);
      }
    });

    for(int i=0; i< courses.length; i++){
      if(!classNameId.contains(courses[i].courseCategoryId)){
        courseNameList.add([courses[i].name ?? '', courses[i].id ?? '']);
        classNameId.add(courses[i].id);
      }
    }
    getGrades().then((value) {
      grades = value;
      gradesFetched = true;
      for(var grade in grades) {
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
      if(mounted) {
        setState(() {}
        );
      }
      debugPrint('in grade@@: ${uniqueGradeIds.length} // $value');
    });
   // getGradeName();
  }

  Future getAccessibleSections() async {
    accessibleSections = [];
    await getGrades().then((value) {
      for(var grade in grades) {
        for(Map<String, SectionAccessModel> ele in Constants.sections) {
          if(ele.keys.first == courses[currentIndex].bundleId && ele.values.first.sectionId?.id == grade.id &&
              (ele.values.first.updateProgress ?? false)) {
            accessibleSections.add(grade);
            break;
          }
        }
      }
      // debugPrint('accessibleSections: $accessibleSections');
      setState(() {});
    });

    // return accessibleSections;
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
     // = provider.plannerUpdateProgressGetter;
    debugPrint('completionStatus1 $updateProgress');
    completionStatus= [];
    for(var planner in coursePlanner) {
      if(planner.courseId == courses[currentIndex].id) {
        if(planner.descriptions != null || (planner.descriptions?.isNotEmpty ?? false)) {
          List description = [];
          for(var desc in (planner.descriptions?? [])) {
            bool found = false; List grade = [];
            for(GradeModel section in accessibleSections) {
              for(var progress in updateProgress) {
                if(progress.descriptionId == desc.id && section.id == progress.sectionId) {
                  found = true;
                  break;
                }
              }
              if(found) {
                grade.add(1);
              } else {
                grade.add(0);
              }
            }
            description.add(grade);
          }
          completionStatus.add(description);
        }
      }
    }
    debugPrint('completionStatus $completionStatus');
  }

  getCompletionStatusForSubject(subjectIndex) {
    int sum =0;
    if(subjectIndex < completionStatus.length) {
      for(int i=0; i< completionStatus[subjectIndex].length; i++) {
        int stat = getCompletionStatusForDescription(subjectIndex, i);
        sum += stat;
      }
      debugPrint('### sum: $sum');
      if((sum == (completionStatus[subjectIndex].length)*2) && accessibleSections.isNotEmpty) {
        return 2;
      } else if(sum == 0) {
        return 0;
      } else {
        return 1;
      }
    }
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
  }

  @override
  Widget build(BuildContext context) {
   var height  =  MediaQuery.of(context).size.height;
    return Consumer<PlannerUpdateProgressProvider>(
      builder: (context, value, child) {
        getPlannerCompletionProgress(value.updateProgress);
        return Scaffold(
            backgroundColor: Colors.white,
            appBar: getBackButtonAppBar (
              context, 'View Planner',
              back: true,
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
                                  icon: Icon(Icons.keyboard_arrow_down_rounded)),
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
                              items: gradeList.map((grade) {
                                return DropdownMenuItem(
                                    value: grade,
                                    child: Text(
                                      grade[0],
                                      style: setTextStyle(14.0, FontWeight.w400),
                                    ));
                              }).toList(),
                              onChanged: (changedGrade) {
                                setState(() {
                                  selectedGrade = changedGrade as List<String>;
                                });

                                // filterCourses();
                              },
                            ),
                          ),
                          const Expanded(flex: 1, child: SizedBox()),
                          Expanded(
                            flex: 12,
                            child: DropdownButton2(
                              isExpanded: true,
                              underline: Container(),
                              value: selectedClass,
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
                              menuItemStyleData: const MenuItemStyleData(
                                  height: 40
                              ),
                              hint: Text(
                                '-- select --',
                                style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                              ),
                              items: courseNameList.map((subject) {
                                return DropdownMenuItem(
                                    value: subject,
                                    child: Text(
                                      subject[0],
                                      style: setTextStyle(14.0, FontWeight.w400),
                                    ));
                              }).toList(),
                              onChanged: (changedSubject) {
                                setState(() {
                                  selectedClass = changedSubject as List<String>;
                                });
                                selectedIndex = courseNameList.indexOf(changedSubject!);
                                // print('@@index $selectedIndex');

                                // filterCourses();
                              },
                            ),
                          )
                        ],
                      ),

                    ),
                    CarouselSlider.builder(
                        itemCount: courses.length,
                        itemBuilder: (context,index, currentIndex){
                          final courseItem = courses[index];
                          List<CoursePlannerModel> subjectsInPlanner = [];

                          for(var planner in coursePlanner) {
                            if(planner.courseId == courses[index].id) {
                              subjectsInPlanner.add(planner);
                              expandableControllerList.add(ExpandableController());
                            }
                          }
                          debugPrint('subjects: $subjectsInPlanner');
                          return Padding(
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
                                            child: Image.network(Constants.capricsUploadsAPI + (courseItem!.fileName), fit: BoxFit.cover,),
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
                                                  style: setTextStyle(14, FontWeight.w600,Colors.white),
                                                ),
                                              ),
                                              Align(
                                                alignment: Alignment.topCenter,
                                                child: Text('${(_currentSliderValue).toStringAsFixed(0)} %',
                                                  style: setTextStyle(12, FontWeight.w500,Colors.white),
                                                ),),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
                                                child: ClipRRect(
                                                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                                                  child: LinearProgressIndicator(
                                                    semanticsLabel: _currentSliderValue.toString() ,
                                                    value: _currentSliderValue/100,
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
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(top: 5,bottom: 10),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                IconButton(
                                                    onPressed: () {},
                                                    visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                                                    padding: const EdgeInsets.all(0),
                                                    icon: Container(
                                                        decoration: BoxDecoration(
                                                            shape: BoxShape.circle,
                                                            color: appColorBlack
                                                        ),
                                                        child: const Padding(
                                                          padding: EdgeInsets.all(2),
                                                          child: Icon(Icons.close, color: (Colors.white), size: 12,),
                                                        ))
                                                ),
                                                IconButton(
                                                  onPressed: () async {
                                                    // if(accessibleSections.isNotEmpty) {
                                                    //   showModalBottomSheet(
                                                    //       context: context,
                                                    //       builder: (context) => SizedBox(
                                                    //         width: double.maxFinite,
                                                    //         child: Column(
                                                    //           mainAxisSize: MainAxisSize.min,
                                                    //           children: [
                                                    //             Padding(
                                                    //               padding: const EdgeInsets.symmetric(vertical: 20),
                                                    //               child: getCircularProgressIndicator(),
                                                    //             ),
                                                    //           ],
                                                    //         ),
                                                    //       )
                                                    //   );
                                                    //   List descriptionIds = [];
                                                    //   for(var subject in subjectsInPlanner) {
                                                    //     for(var description in (subject.descriptions ?? [])) {
                                                    //       descriptionIds.add(description.id);
                                                    //     }
                                                    //   }
                                                    //   List subjectPlannerIds = [];
                                                    //   // for(var description in (subjectInPlanner.descriptions ?? [])) {
                                                    //   //   descriptionIds.add(description.id);
                                                    //   // }
                                                    //   List filteredList = [];
                                                    //   await getSectionsFilteredList(value.updateProgress, subjectInPlanner.id, descriptionIds).then((list) {
                                                    //     filteredList = list;
                                                    //   });
                                                    //   // setState(() {});
                                                    //   popScreen(context);
                                                    //   debugPrint('filtered List 0: $filteredList');
                                                    //   showMarkCompleteBottomSheet(value.updateProgress, filteredList);
                                                    // }
                                                    // else {
                                                    //   showSnackbar(context, 'You do not have access to any section to mark progress!', duration: 1);
                                                    // }
                                                  },
                                                  visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                                                  padding: const EdgeInsets.all(0),
                                                  icon: const Icon(Icons.check_circle, color: (Colors.green), size: 20,),
                                                ),
                                              ],
                                            ),
                                          ),
                                          HtmlWidget(
                                            html_parser.parse(courses[index].outcome).outerHtml,
                                            textStyle: const TextStyle(
                                                fontFamily: 'Poppins'
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          ListView.builder(
                                            itemCount: subjectsInPlanner.length,
                                            shrinkWrap: true,
                                            physics: const NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, subjectIndex) {
                                              final subjectInPlanner = subjectsInPlanner[subjectIndex];
                                              int subjectStat = getCompletionStatusForSubject(subjectIndex);
                                              debugPrint('Subject stat: $subjectStat');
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
                                                          color: getColorFromHexString(subjectInPlanner.subjectId?.colorCode),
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
                                                                                Image.network(Constants.capricsUploadsAPI + (subjectInPlanner.subjectId?.icon ?? ''), fit: BoxFit.cover,)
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
                                                                          await getSectionsFilteredList(value.updateProgress, subjectInPlanner.id, descriptionIds).then((list) {
                                                                            filteredList = list;
                                                                          });
                                                                          // setState(() {});
                                                                          popScreen(context);
                                                                          debugPrint('filtered List 0: $filteredList');
                                                                          showMarkCompleteBottomSheet(value.updateProgress, filteredList);
                                                                        }
                                                                        else {
                                                                          showSnackbar(context, 'You do not have access to any section to mark progress!', duration: 1);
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
                                                          color: getColorFromHexString(subjectInPlanner.subjectId?.colorCode).withOpacity(0.5),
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
                                                                    child: Text(
                                                                      description?.text ?? 'Description',
                                                                      style: setTextStyle(10, FontWeight.w500,),
                                                                      maxLines: 1,
                                                                      overflow: TextOverflow.ellipsis,
                                                                    ),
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
                                                                        await getSectionsFilteredList(value.updateProgress, subjectInPlanner.id, [description?.id]).then((list) {
                                                                          filteredList = list;
                                                                        });
                                                                        // setState(() {});
                                                                        popScreen(context);
                                                                        debugPrint('filtered List 0: $filteredList');
                                                                        showMarkCompleteBottomSheet(value.updateProgress, filteredList);
                                                                      }
                                                                      else {
                                                                        showSnackbar(context, 'You do not have access to any section to mark progress!', duration: 1);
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
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        options: CarouselOptions(
                            initialPage: selectedIndex,
                            height: animationsHeight == 0 ? height * 0.78 : height * 0.73,
                            viewportFraction: 1.0,
                            enableInfiniteScroll: false,
                            onPageChanged: (index , reason) {
                              debugPrint("in change ${reason.name}");
                              currentIndex = index;
                              getAccessibleSections();
                              // getCompletionStatusForDescription(subjectIndex, descIndex)
                              setState(() {});
                            }
                        )
                    )
                  ],
                ),
              ):
              Center(
                child: getCircularProgressIndicator(),
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            floatingActionButton: Padding(
              padding: const EdgeInsets.only(top:10,bottom: 10,left: 40,right: 40),
              child:  yellowRoundedButton(() {
                debugPrint('!@# course id: ${courses[currentIndex].id} // ${courses[currentIndex].name}');
                nextScreen(context, DailyPlanner(course: courses[currentIndex],));
              },'View Planner'),
            )
        );
      },
    );
  }

  Future getSectionsFilteredList(updateProgress, subjectPlannerId, descriptionIdList) async{
    List filteredList = [];
    bool found = false, allMarked = false;
    for(var grade in accessibleSections) {
      debugPrint('###in grade');
      found = false; allMarked = false;
      for(String descriptionId in descriptionIdList) {
        debugPrint('###in description');
        for(var item in updateProgress) {
          debugPrint('###in progress');
          if(item.coursePlannerId == subjectPlannerId &&
              item.descriptionId == descriptionId &&
              item.sectionId == grade.id) {
            debugPrint('###in if');
            // found = false;
            allMarked = true;
            // filteredList.add([subjectPlannerId, descriptionIdList, grade.id, false]);
            break;
          } else {
            allMarked = false;
          }
        }
        if(!allMarked) {
          filteredList.add([subjectPlannerId, descriptionIdList, grade.id, false]);
          found = false;
          break;
        }
      }
      if(allMarked) {
        filteredList.add([subjectPlannerId, descriptionIdList, grade.id, true]);
      }
    }
    return filteredList;
  }

  showMarkCompleteBottomSheet(updateProgress, filteredList) {
    debugPrint('filtered list: $filteredList');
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
                                      value: filteredList[index][3],
                                      activeColor: appColorYellow,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      visualDensity: const VisualDensity(horizontal: -4.0),
                                      onChanged: (val) {
                                        setState(() {
                                          filteredList[index][3] = val!;
                                        });
                                        print('on change: $filteredList');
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
                          child: bottomSheetsButton(context, 'Save', () async{
                            setState(() {saveTapped = true;});
                            for(var section in filteredList) {
                              for(String descriptionId in section[1]) {
                                bool found = false;
                                if(updateProgress.isNotEmpty) {
                                  for(CoursePlannerUpdateProgressModel item in updateProgress) {
                                    if(item.coursePlannerId == section[0] &&
                                        item.descriptionId == descriptionId &&
                                        item.sectionId == section[2] && !section[3]) {
                                      debugPrint('###in 1');
                                      await deleteCoursePlannerProgressComplete(context, item.id).then((value) {
                                        if(value) {
                                          // popScreen(context);
                                        } else {
                                          showSnackbar(context, 'Failed to update completion progress!');
                                        }
                                      });
                                    }
                                    else if(section[3]) {
                                      if(item.coursePlannerId == section[0] &&
                                          item.descriptionId == descriptionId &&
                                          item.sectionId == section[2]) {
                                        found = true;
                                      }
                                    }
                                    else {
                                      debugPrint('###in 4');
                                    }
                                  }
                                  if(!found && section[3]) {
                                    await markCoursePlannerProgressComplete(
                                        context, section[0], descriptionId, section[2]);
                                  }
                                }
                                else if(section[3]){
                                  await markCoursePlannerProgressComplete(
                                  context, section[0], descriptionId, section[2]);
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
