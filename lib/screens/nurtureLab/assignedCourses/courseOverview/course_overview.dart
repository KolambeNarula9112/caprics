import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseOverview/course_overview_related_courses.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseOverview/topic_screen.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class CourseOverview extends StatefulWidget {
  final List<CourseModel> courseList;
  final CourseCategoryModel lessonPlanCategory;
  final String currentBranchId;
  final List<GradeModel> grades;

  const CourseOverview({
    required this.courseList,
    required this.lessonPlanCategory,
    required this.currentBranchId,
    required this.grades,
    super.key
  });

  @override
  State<CourseOverview> createState() => _CourseOverviewState();
}

class _CourseOverviewState extends State<CourseOverview> {
  TextEditingController searchController = TextEditingController();
  List<ExpandableController> expandableControllerList = [];
  List<String>? selectedGrade, selectedSubject;
  List<String> uniqueGradeIds = [], uniqueSubjectIds = [];
  List<List<String>> gradeList = [], subjectList = [];
  List<CourseModel> filteredCourses = [];
  List<CourseDetailsModel> courseDetailsList = [], filteredCourseDetailsList = [];
  bool courseDetailsFetched = false;
  late final List<GradeModel> grades;

  @override
  void initState() {
    super.initState();
    grades = widget.grades;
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
      }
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

      selectedGrade = (gradeList.isNotEmpty)? gradeList[0] : selectedGrade;
      selectedSubject = (subjectList.isNotEmpty)? subjectList[0] : selectedSubject;
      filteredCourses = widget.courseList;
      filterCourses();
      setState(() {});
    });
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
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: courseDetailsFetched
            ? SafeArea(
                child: CustomScrollView(
                  slivers: [
                    getBackButtonSliverAppBar(context, 'Course Overview'),
                    SliverToBoxAdapter(
                      child:
                      Padding(
                        padding: const EdgeInsets.only(left: 15, right:15, bottom: 10),
                        child: TextFormField(
                          onChanged: (searchInput){
                            filteredCourses = widget.courseList.where((course) =>
                                (course.name.toLowerCase().contains(searchInput.toLowerCase())
                                    && (course.gradeId.id == selectedGrade?[1])
                                    && (course.subjectId.id == selectedSubject?[1])
                                )
                            ).toList();
                            filteredCourseDetailsList = courseDetailsList.where((course) {
                              int index = courseDetailsList.indexOf(course);
                              return (widget.courseList[index].name.toLowerCase().contains(searchInput.toLowerCase())
                                  && (widget.courseList[index].gradeId.id == selectedGrade?[1])
                                  && (widget.courseList[index].subjectId.id == selectedSubject?[1])
                              );
                            }).toList();
                            setState(() {});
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
                        delegate: SliverChildBuilderDelegate((context, index) {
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
                                  ]
                              ),
                              child: ExpandablePanel(
                                  controller: expandableControllerList[index]..addListener(() {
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
                                              expandableControllerList[index].expanded
                                                  ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                                  : BorderRadius.circular(10),
                                              color: appColorCream,
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                              child: Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Flexible(
                                                    child: Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        expandableControllerList[index].expanded?
                                                        const Icon(
                                                          Icons.keyboard_arrow_up_rounded,
                                                        ):
                                                        const Icon(
                                                          Icons.keyboard_arrow_down_rounded,
                                                        ),
                                                        const SizedBox(width: 8),
                                                        Flexible(
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                filteredCourses[index].name,
                                                                style: setTextStyle(15, FontWeight.w500),
                                                              ),
                                                              Text(
                                                                '${filteredCourseDetailsList[index].topics.length} ${filteredCourseDetailsList[index].topics.length > 1 ? widget.lessonPlanCategory.topicAliasPlural : widget.lessonPlanCategory.topicAliasSingular}',
                                                                style: setTextStyle(14, FontWeight.w400),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  if(filteredCourseDetailsList[index].durationValue > 0)
                                                    Row(
                                                      children: [
                                                        const Icon(
                                                          Icons.access_time_rounded,
                                                          size: 18,
                                                        ),
                                                        const SizedBox(width: 5),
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
                                  expanded: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
                                    child: Column(
                                      children: [
                                        FutureBuilder(
                                            future: lessonPlanOverview(context, filteredCourses[index].id),
                                            builder: (context, snapshot) {
                                              if (snapshot.hasError || snapshot.data.toString() == 'error') {
                                                return const Text('Failed to load related tags!');
                                              } else if (!snapshot.hasData) {
                                                return Center(child: CircularProgressIndicator(color: appColorYellow,),);
                                              } else {
                                                CourseOverviewModel? courseOverview;
                                                if (snapshot.data.toString() != 'empty') {
                                                  courseOverview = snapshot.data;
                                                }
                                                return Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Wrap(
                                                          spacing: 8,
                                                          children: courseOverview?.courseLevelCategories?.map((e) =>
                                                              GestureDetector(
                                                                onTap: () {
                                                                  int index = courseOverview?.courseLevelCategories?.indexOf(e) ?? 0;
                                                                  nextScreen(
                                                                      context,
                                                                      CourseOverviewRelatedCourses(courseOverview!.courseLevelCategories!, filteredCourses[index], index));
                                                                  },
                                                                child:
                                                                e.categoryId == null?
                                                                const SizedBox.shrink():
                                                                Container(
                                                                  decoration: BoxDecoration(
                                                                    borderRadius: BorderRadius.circular(20),
                                                                    color: getColorFromHexString(e.categoryId?.colorCode),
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
                                                                        child: ClipRRect(borderRadius: BorderRadius.circular(100), child: Image.network(Constants.capricsUploadsAPI + (e.categoryId!.logo))),
                                                                      ),
                                                                      const SizedBox(width: 4),
                                                                      Flexible(
                                                                          child: Text(
                                                                            '${e.courses!.length} ${e.courses!.length > 1 ? e.categoryId!.courseAliasPlural : e.categoryId!.courseAliasSingular}',
                                                                            style: setTextStyle(13, FontWeight.w500),
                                                                            overflow: TextOverflow.ellipsis,
                                                                          )),
                                                                      const SizedBox(width: 8),
                                                                    ],
                                                                  ),
                                                                ),
                                                              )).toList() ?? []),
                                                    ),
                                                    const SizedBox(height: 10),
                                                    Column(
                                                        children: filteredCourseDetailsList[index].topics.map((TopicModel topic) {
                                                          int? topicDuration = topic.duration == -1? topic.subTopics.length: topic.duration;
                                                          return Column(
                                                            children: [
                                                              GestureDetector(
                                                                onTap: () {
                                                                  nextScreen(context, TopicScreen(courseOverview: courseOverview, topic: topic, course: filteredCourses[index], currentBranchId: widget.currentBranchId));
                                                                },
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                      color: Colors.white,
                                                                      borderRadius: BorderRadius.circular(10),
                                                                      border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1)),
                                                                      boxShadow: [
                                                                        BoxShadow(color: Colors.grey.withOpacity(0.4), offset: const Offset(0, 0), blurRadius: 4, spreadRadius: 0.1)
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
                                                                            child: Column(
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Text(
                                                                                  topic.topicName ?? '',
                                                                                  style: setTextStyle(16, FontWeight.w500),
                                                                                ),
                                                                                if(topicDuration > 0)
                                                                                  Text(
                                                                                    '$topicDuration ${(topicDuration) > 1 ? widget.lessonPlanCategory.subTopicAliasPlural : widget.lessonPlanCategory.subTopicAliasSingular}',
                                                                                    style: setTextStyle(13, FontWeight.w400),
                                                                                  )
                                                                              ],
                                                                            ),
                                                                          ),
                                                                          const SizedBox(width: 5),
                                                                          const Row(
                                                                            children: [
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
                                                                                    int index = courseOverview?.topicLevel?[i].categories?.indexOf(e) ?? 0;
                                                                                    nextScreen(context, CourseOverviewRelatedCourses(courseOverview!.topicLevel![i].categories!, filteredCourses[index], index));
                                                                                  },
                                                                                  child: Container(
                                                                                    decoration: BoxDecoration(
                                                                                      borderRadius: BorderRadius.circular(20),
                                                                                      color:e.categoryId?.colorCode ==null? Colors.red:  getColorFromHexString(e.categoryId?.colorCode),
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
                                                                                            '${e.courses!.length} ${e.courses!.length > 1 ? e.categoryId!.topicAliasPlural : e.categoryId?.topicAliasSingular}',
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
                                                              const SizedBox(height: 10),
                                                            ],
                                                          );
                                                        })
                                                            .toList()),
                                                          ],
                                                        );
                                                      }
                                            }),
                                      ],
                                    ),
                                  )
                              ),
                            ));
                          },
                            childCount: filteredCourses.length
                        )
                    )
                  ],
                )
              )
            : Center(child: CircularProgressIndicator(color: appColorYellow,),)
    );
  }
}
