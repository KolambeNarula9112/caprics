import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/course_thumbnail_widget.dart';
import 'package:caprics/helperFunctions/get_category_widget.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/studentProgress/classwise_assign_course_student_list.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/studentProgress/student_progress_view_details.dart';
import 'package:caprics/services/studentProgress/get_course_progress.dart';
import 'package:caprics/services/studentProgress/get_students_by_course.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_percent_indicator.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:provider/provider.dart';

class GradeDetails extends StatefulWidget {
  final GradeModel grade;
  final List<CourseCategoryModel> uniqueCategories;// = [];
  final List<CourseModel> courses;// = [];

  const GradeDetails(this.grade, {this.uniqueCategories = const [], this.courses = const[], super.key});

  @override
  State<GradeDetails> createState() => _GradeDetailsState();
}

class _GradeDetailsState extends State<GradeDetails> with TickerProviderStateMixin {
  late TabController tabController;
  bool fetchedData = false;
  final List<List<String>> subjectList =[]; // = ['Subject'];
  List<String>? selectedSubject;// = 'Subject';
  List<CourseProgressModel> courseProgressList = [];
  List<Map<String, List>> overallCourseProgress = [];
  late CourseCategoryModel currentCategory;
  List<String> courseIdList = [];
  List<CourseModel> filteredCourseList = [];
  List<int> statusCount = [];
  @override
  void initState() {
    super.initState();
    // debugPrint('!#@@${widget.grade.sections[0].subject.name}');
    currentCategory = widget.uniqueCategories[0];
    tabController = TabController(length: widget.uniqueCategories.length, vsync: this);
    for(var subject in widget.grade.sections) {
      if(subject.subject != null) {
        subjectList.add([subject.subject!.name, subject.subject!.subjectId]);
      }
    }
    if(subjectList.isNotEmpty) {
      selectedSubject = subjectList[0];
    }
    filterCourses();
    Future.wait(
        widget.courses.map((e) => getCourseProgress(e.id)).
        toList()).then((value) {
          courseProgressList = value;
          // debugPrint('result of ${courseProgressList.length}');
          for(CourseProgressModel courseProgress in courseProgressList) {
            List progress = [0,0];
            for(int i=0; i<(courseProgress.courseProgress?.length ?? 0); i++) {
              progress[0] += courseProgress.courseProgress?[i].progress?[0];
              progress[1] += courseProgress.courseProgress?[i].progress?[1];
            }
            overallCourseProgress.add({courseProgress.courseId!: progress});
          }
          if(mounted) {
            setState(() {});
          }
          // debugPrint('in then: $overallCourseProgress');
    });
  }

  filterCourses() async {
    courseIdList = [];
    filteredCourseList = [];
    statusCount = [];
    for(CourseModel course in widget.courses) {
      if(course.courseCategoryId == currentCategory.id &&
          course.subjectId.id == selectedSubject?[1] && widget.grade.gradeId == course.gradeId.id){
        filteredCourseList.add(course);
        courseIdList.add(course.id);
        int count =0;

        await getStudentsBySectionAndCourse(widget.grade.id, course.id).then((value) {
          for(var element in value) {
            if(element.course?.isActive ?? false){
              count++;
            }
          }
          statusCount.add(count);
        });
      }
    }
    fetchedData = true;
    if(mounted) {
      setState(() {
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CourseProgressDetailsProvider>
      (builder: (context, courseProgress, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: NestedScrollView(
              floatHeaderSlivers: true,
              headerSliverBuilder: (context, innerBoxIsScrolled) =>
              [
                getBackButtonSliverAppBar(context, widget.grade.sectionName, search: false)
              ],
              body: !fetchedData?
              Center(child: getCircularProgressIndicator()):
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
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
                                    ),
                                    iconStyleData: const IconStyleData(
                                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                                    hint: Text(
                                      '-- select --',
                                      style: setTextStyle(
                                          12.0, FontWeight.w700, Colors.grey),
                                    ),
                                    items: subjectList.map((subject) {
                                      return DropdownMenuItem(
                                          value: subject,
                                          child: Text(
                                            subject[0],
                                            style: setTextStyle(14.0, FontWeight.w400),
                                          ));
                                    }).toList(),
                                    onChanged: (changedSubject) {
                                      setState(() {
                                        selectedSubject = changedSubject as List<String>;
                                        filterCourses();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Center(
                              child: IntrinsicWidth(
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: appColorYellow.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(100)),
                                  child: TabBar(
                                      tabAlignment: TabAlignment.start,
                                      controller: tabController,
                                      isScrollable: true,
                                      splashFactory: NoSplash.splashFactory,
                                      dividerColor: Colors.transparent,
                                      indicatorColor: Colors.transparent,
                                      indicatorWeight: 0.1,
                                      padding: const EdgeInsets.all(5),
                                      labelPadding: const EdgeInsets.symmetric(vertical: 0),
                                      labelColor: Colors.black,
                                      labelStyle: setTextStyle(12, FontWeight.w600),
                                      unselectedLabelStyle: setTextStyle(12, FontWeight.w400),
                                      indicator: BoxDecoration(
                                          color: appColorYellow,
                                          borderRadius: BorderRadius.circular(100)),
                                      onTap: (index) {
                                        setState(() {
                                          currentCategory = widget.uniqueCategories[tabController.index];
                                          filterCourses();
                                        });
                                      },
                                      tabs: [
                                        for (int i = 0; (i < widget.uniqueCategories.length && widget.uniqueCategories[i].isAssignedToStudents); i++)
                                          tabBarText(widget.uniqueCategories[i].name, i, tabController.index)
                                      ]),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      filteredCourseList.isEmpty?
                      Center(child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text('No courses available!', style: setTextStyle(18, FontWeight.w500),),
                      )):
                      (statusCount.isEmpty)?
                      Center(child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: getCircularProgressIndicator(),
                      )):
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filteredCourseList.length,
                        itemBuilder: (context, index) {
                          // debugPrint('### status: $statusCount');
                          List progress = [0,1];
                          for(Map<String, List> element in overallCourseProgress) {
                            if(element.keys.first == filteredCourseList[index].id) {
                              progress = element[element.keys.first]!;
                            }
                          }
                          bool? isAssignAccess, isViewAccess;
                          for(var section in Constants.sections) {
                            if(section.keys.first == filteredCourseList[index].bundleId && section.values.first.sectionId?.id == widget.grade.id) {
                              isAssignAccess = section.values.first.assignCourse;
                              isViewAccess = section.values.first.viewCourse;
                            }
                          }

                          return GestureDetector(
                            onTap: (){
                              nextScreen(context, CourseDetails(filteredCourseList[index], getCategoryWidget(currentCategory.id, widget.uniqueCategories), currentCategory));
                            },
                            child: Card(
                              surfaceTintColor: Colors.white,
                              color: Colors.white,
                              elevation: 10,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Flexible(
                                    child: IntrinsicHeight(
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(5.0),
                                            child: ClipRRect(
                                                borderRadius: BorderRadius.circular(10),
                                                child: courseThumbnailWidget(filteredCourseList[index].fileName.split('.').last, filteredCourseList[index].fileName, 1.35)
                                            ),
                                          ),
                                          Positioned(
                                            top: 10,
                                            left: 10,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(40),
                                                  color: appColorYellow
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                child: Text(widget.grade.gradeName, style: setTextStyle(10, FontWeight.w500),),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 10,
                                            left: 10,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(40),
                                                  color: getColorFromHexString(currentCategory.colorCode)
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Padding(
                                                    padding: const EdgeInsets.all(2),
                                                    child: ClipRRect(
                                                      borderRadius: BorderRadius.circular(100),
                                                      child: Image.network(
                                                        Constants.capricsUploadsAPI + currentCategory.logo,
                                                        fit: BoxFit.cover,
                                                        height: 15,
                                                      ),
                                                    ),
                                                  ),
                                                  Text(currentCategory.name, style: setTextStyle(10, FontWeight.w500)),
                                                  const SizedBox(width: 5,)
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    // flex: 6,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Flexible(child: Text(filteredCourseList[index].name, maxLines: 2, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
                                              getCircularPercentIndicatorWidget(progress[0]/(progress[1]==0?1:progress[1]), '${(progress[0]/(progress[1]==0?1:progress[1])*100).toInt()}%'),
                                            ],
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(26),
                                              color: getColorFromHexString(filteredCourseList[index].subjectId.colorCode), //const Color.fromRGBO(141, 205, 251, 1)
                                            ),
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                            child: Text(selectedSubject![0], style: setTextStyle(10, FontWeight.w500),),
                                          ),
                                          const SizedBox(height: 8),
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Wrap(
                                              spacing: 8,
                                              children: [
                                                Row(
                                                  children: [
                                                    SvgPicture.asset('assets/icons/duration.svg', height: 13),
                                                    const SizedBox(width: 4,),
                                                    Text('${filteredCourseList[index].durationValue} ${filteredCourseList[index].durationUnit}' , style: setTextStyle(10, FontWeight.w400)),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    ImageIcon(const AssetImage('assets/icons/calendarClock.png'), size: 12, color: Colors.black.withOpacity(0.8), ),
                                                    Text(' Monday - ', style: setTextStyle(10, FontWeight.w400)),
                                                    Text(' 2 days ago', style: setTextStyle(10, FontWeight.w400, appColorRed)),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Wrap(
                                            spacing: 5,
                                            runSpacing: 5,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(26),
                                                      color: appColorRed, // const Color.fromRGBO(141, 205, 251, 1)
                                                    ),
                                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                                    child: Text(statusCount[index].toString(), style: setTextStyle(12, FontWeight.w500, Colors.white),),
                                                  ),
                                                  const SizedBox(width: 3,),
                                                  Text('Not Started', style: setTextStyle(10, FontWeight.w600),)
                                                ],
                                              ),
                                              // Row(
                                              //   mainAxisSize: MainAxisSize.min,
                                              //   children: [
                                              //     Container(
                                              //       decoration: BoxDecoration(
                                              //         borderRadius: BorderRadius.circular(26),
                                              //         color: appColorOrange, // const Color.fromRGBO(141, 205, 251, 1)
                                              //       ),
                                              //       padding: const EdgeInsets.symmetric(horizontal: 8),
                                              //       child: Text('18', style: setTextStyle(12, FontWeight.w500, Colors.white),),
                                              //     ),
                                              //     const SizedBox(width: 3,),
                                              //     Text('Started', style: setTextStyle(10, FontWeight.w600),)
                                              //   ],
                                              // ),
                                              // Row(
                                              //   mainAxisSize: MainAxisSize.min,
                                              //   children: [
                                              //     Container(
                                              //       decoration: BoxDecoration(
                                              //         borderRadius: BorderRadius.circular(26),
                                              //         color: appColorGreen, // const Color.fromRGBO(141, 205, 251, 1)
                                              //       ),
                                              //       padding: const EdgeInsets.symmetric(horizontal: 8),
                                              //       child: Text('18', style: setTextStyle(12, FontWeight.w500, Colors.white),),
                                              //     ),
                                              //     const SizedBox(width: 3,),
                                              //     Text('Completed', style: setTextStyle(10, FontWeight.w600),)
                                              //   ],
                                              // ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          if(currentCategory.isAssignedToStudents)
                                            Row(
                                              children: [
                                                if(isAssignAccess ?? false)
                                                  InkWell(
                                                    onTap: () {
                                                      nextScreen(
                                                          context,
                                                          ClassAssignCourseStudentList(
                                                            courseId: filteredCourseList[index].id,
                                                            course: filteredCourseList[index],
                                                            sectionId: widget.grade.id,
                                                            assignedStudentsCallback: filterCourses,
                                                          ));
                                                    },
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(20),
                                                          color: Colors.black
                                                      ),
                                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                      child: Text('Assign', style: setTextStyle(14, FontWeight.w500, Colors.white),),
                                                    ),
                                                  ),
                                                const Flexible(child: SizedBox(width: 10,)),
                                                if(isViewAccess ?? false)
                                                  InkWell(
                                                    onTap: () {
                                                      nextScreen(context, StudentProgressViewDetails(courseId: filteredCourseList[index].id, course: filteredCourseList[index], grade: widget.grade));
                                                    },
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(20),
                                                          color: appColorYellow
                                                      ),
                                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                      child: Text('View Details', style: setTextStyle(14, FontWeight.w500),),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      )

                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
