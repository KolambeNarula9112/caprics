import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/studentProgress/classwise_assign_course_instructions.dart';
import 'package:caprics/services/studentProgress/get_students_by_course.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/student_progress_details_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ClassAssignCourseStudentList extends StatefulWidget {
  final String courseId, sectionId;
  final CourseModel course;
  final Function assignedStudentsCallback;

  const ClassAssignCourseStudentList(
      {required this.courseId, required this.course, required this.assignedStudentsCallback, required this.sectionId, super.key});

  @override
  State<ClassAssignCourseStudentList> createState() =>
      _ClassAssignCourseStudentListState();
}

class _ClassAssignCourseStudentListState extends State<ClassAssignCourseStudentList> with TickerProviderStateMixin {
  late TabController tabController;
  bool unassignedSelectAll = false, assignedSelectAll = false, unAssignTapped = false;
  List<Map<StudentBySectionIdModel, bool>> studentList = [];
  int currentTab = 0;
  String searchInput = '';
  late StudentProgressDetailsProvider studentProgressProvider;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    studentProgressProvider =  Provider.of<StudentProgressDetailsProvider>(context, listen: false);
    studentProgressProvider.getStudents(widget.courseId, widget.sectionId);
  }

  @override
  Widget build(BuildContext context) {
    studentList = context.watch<StudentProgressDetailsProvider>().studentListGetter;
    // debugPrint('###student list: $studentList');
    List<Map<StudentBySectionIdModel, bool>> filteredStudentList = [];
    List<Map<StudentBySectionIdModel, bool>> searchFilteredStudentList = [];
    for (Map<StudentBySectionIdModel, bool> student in studentList) {
      // debugPrint('###student: ${student.keys.first.course}');
      if ((student.keys.first.course?.isActive ?? false) && currentTab == 0) {
        filteredStudentList.add(student);
      } else if (!(student.keys.first.course?.isActive ?? false) &&
          currentTab == 1) {
        filteredStudentList.add(student);
      }
    }
    searchFilteredStudentList = filteredStudentList.where((element) {
      String name = '${element.keys.first.studentDetailsModel?.fName ?? ''} ${element.keys.first.studentDetailsModel?.fName ?? ''}';
      return name.toLowerCase().contains(searchInput.toLowerCase());
    }).toList();
    // debugPrint('filtered stud: $filteredStudentList');

    return Consumer<StudentProgressDetailsProvider>(
        builder: (context, value, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: NestedScrollView(
                floatHeaderSlivers: true,
                headerSliverBuilder: (context, innerBoxIsScrolled) =>
                [
                  getBackButtonSliverAppBar(context, 'Assign Course')
                ],
                body: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 20, right: 20, bottom: 10),
                          child: Container(
                            decoration: BoxDecoration(
                                color: appColorYellow.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(100)),
                            child: TabBar(
                                controller: tabController,
                                splashFactory: NoSplash.splashFactory,
                                dividerColor: Colors.transparent,
                                indicatorColor: Colors.transparent,
                                indicatorWeight: 0.1,
                                padding: const EdgeInsets.all(5),
                                labelPadding: const EdgeInsets.symmetric(vertical: 0),
                                labelColor: Colors.black,
                                labelStyle: setTextStyle(14, FontWeight.w600),
                                unselectedLabelStyle: setTextStyle(
                                    12, FontWeight.w400),
                                indicatorSize: TabBarIndicatorSize.tab,
                                indicator: BoxDecoration(
                                    color: appColorYellow,
                                    borderRadius: BorderRadius.circular(100)),
                                onTap: (index) {
                                  currentTab = index;
                                  searchInput = '';
                                  currentTab == 0? unassignedSelectAll = false : assignedSelectAll = false;
                                  setState(() {
                                  });
                                },
                                tabs: [
                                  tabBarText('Assigned', 0, tabController.index),
                                  tabBarText('Unassigned', 1, tabController.index)
                                ]),
                          ),
                        ),
                        filteredStudentList.isEmpty ?
                        Center(child: Text('No students available!', style: setTextStyle(15, FontWeight.w400))) :
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: TextFormField(
                                decoration: filterDropDownDecoration.copyWith(
                                  contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  hintText: 'Search...',
                                  hintStyle: setTextStyle(14, FontWeight.w400),
                                  suffixIcon: const Padding(
                                    padding:
                                    EdgeInsets.only(top: 12, bottom: 12, right: 20),
                                    child:
                                    ImageIcon(AssetImage('assets/icons/search.png')),
                                  ),
                                ),
                                onChanged: (search) {
                                  searchInput = search;
                                  setState(() {});
                                },
                              ),
                            ),
                            if(searchFilteredStudentList.isNotEmpty)
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Select All',
                                          style: setTextStyle(20, FontWeight.w500),),
                                        Checkbox(
                                          value: currentTab == 0? assignedSelectAll: unassignedSelectAll,
                                          activeColor: appColorYellow,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          materialTapTargetSize: MaterialTapTargetSize.padded,
                                          onChanged: (val) {
                                            setState(() {
                                              currentTab == 0? (assignedSelectAll = val!): (unassignedSelectAll = val!);
                                            });
                                          },
                                        )
                                      ],
                                    ),
                                  ),
                                  Column(
                                      children: searchFilteredStudentList.map((student) {
                                        return InkWell(
                                          onTap: () {
                                            setState(() {
                                              student[student.keys.first] =
                                              !student[student.keys.first]!;
                                              // student[0] = !student[0];
                                            });
                                          },
                                          child: Container(
                                            color: (student[student.keys.first]! || unassignedSelectAll || assignedSelectAll)? const Color.fromRGBO(248, 248, 248, 1) : Colors.transparent,
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Checkbox(
                                                        value: (currentTab == 0? assignedSelectAll:unassignedSelectAll)
                                                            ? true
                                                            : student[student.keys.first],
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(5),
                                                        ),
                                                        activeColor: appColorYellow,
                                                        onChanged: (val) {
                                                          setState(() {
                                                            student[student.keys.first] = val!;
                                                          });
                                                        }
                                                    ),
                                                    (student.keys.first.studentDetailsModel?.photograph !=
                                                        null) ?
                                                    CircleAvatar(
                                                      minRadius: 25,
                                                      maxRadius: 25,
                                                      foregroundImage: NetworkImage(
                                                          Constants.capricsUploadsAPI +
                                                              (student.keys.first.studentDetailsModel
                                                                  ?.photograph ?? 'file')),
                                                    ) :
                                                    const CircleAvatar(
                                                      minRadius: 25,
                                                      maxRadius: 25,
                                                      foregroundImage: AssetImage(
                                                          'assets/images/course.png'),
                                                    ),
                                                    const SizedBox(width: 10,),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          '${(student.keys.first.studentDetailsModel?.fName) ?? 'First_N'} ${(student.keys.first.studentDetailsModel?.lName) ?? 'Last_N'}',
                                                          style: setTextStyle(16, FontWeight.w400),
                                                        ),
                                                        Text(
                                                          student.keys.first.studentDetailsModel?.email ?? '@mail',
                                                          style: setTextStyle(12, FontWeight.w300),
                                                        ),
                                                        if(currentTab == 0)
                                                          Row(
                                                            children: [
                                                              Text('Due date: ', style: setTextStyle(12, FontWeight.w600),),
                                                              Text(
                                                                DateFormat('dd-MM-yyyy').format(DateTime.parse(student.keys.first.course?.dueDate ?? '1801-12-30')),
                                                                style: setTextStyle(12, FontWeight.w300),
                                                                // student.keys.first.course?.dueDate ?? ''
                                                              )
                                                            ],
                                                          )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                if(currentTab == 0 && student.keys.first.course?.teacherInstruction != null && (student.keys.first.course?.teacherInstruction ?? '').isNotEmpty)
                                                  IconButton(
                                                      onPressed: () {
                                                        showDialog(
                                                            context: context,
                                                            builder: (context) {
                                                              return AlertDialog(
                                                                scrollable: true,
                                                                title: Text('Teacher\'s Instructions', style: setTextStyle(16, FontWeight.w600),),
                                                                content: Text(student.keys.first.course?.teacherInstruction ?? '', style: setTextStyle(13, FontWeight.w400),),
                                                              );
                                                            }
                                                        );
                                                      },
                                                      icon: const Icon(Icons.info_outline_rounded)
                                                  ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }).toList()
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 30),
                                      child: currentTab == 0?
                                      yellowRoundedButton(() async{
                                        bool selectedAtLeastOne = false;
                                        for (var student in searchFilteredStudentList) {
                                          if (student[student.keys.first] ?? false) {
                                            selectedAtLeastOne = true;
                                            break;
                                          }
                                        }
                                        if(selectedAtLeastOne || assignedSelectAll){
                                          bool failFlag = false;
                                          unAssignTapped = true;
                                          setState(() {});
                                          for (var student in searchFilteredStudentList) {
                                            if ((student[student.keys.first] ?? false) || assignedSelectAll) {
                                              updateStudentsWithAssignedCourse(
                                                  widget.courseId,
                                                  (student.keys.first.course?.dueDate ?? ''),
                                                  (student.keys.first.course?.teacherInstruction ?? ''),
                                                  student.keys.first.studentDetailsModel!.id,
                                                  false
                                              ).then((val){
                                                if(val.toString().toLowerCase() == 'failed') {
                                                  failFlag = true;
                                                }
                                              });
                                              if(failFlag) break;
                                            }
                                          }
                                          if(failFlag){
                                            unAssignTapped = false;
                                            setState(() {});
                                            showSnackbar(context, 'Could not un-assign students right now.\nPlease try again!');
                                          } else{
                                            await Future.delayed(const Duration(seconds: 1));
                                            await context.read<StudentProgressDetailsProvider>().getStudents(widget.courseId, widget.sectionId);
                                            widget.assignedStudentsCallback();
                                            unAssignTapped = false;
                                            setState(() {});
                                          }
                                        }
                                        else{
                                          showSnackbar(context, 'Please select at least one student!');
                                        }
                                      }, 'Un-assign', tapped: unAssignTapped):
                                      yellowRoundedButton(() {
                                        bool selectedAtLeastOne = false;
                                        for (var student in searchFilteredStudentList) {
                                          if (student[student.keys.first] ?? false) {
                                            selectedAtLeastOne = true;
                                            break;
                                          }
                                        }
                                        (selectedAtLeastOne || unassignedSelectAll) ?
                                        nextScreen(
                                            context,
                                            ClassAssignCourseInstructions(
                                              studentList: studentList,
                                              courseId: widget.courseId,
                                              gradeId: widget.sectionId,
                                              course: widget.course,
                                              selectAll: unassignedSelectAll,
                                              assignedStudentCallback: widget.assignedStudentsCallback,
                                            )
                                        ) :
                                        showSnackbar(context, 'Please select at least one student!');
                                      }, 'Next')
                                  )
                                ],
                              )
                          ],
                        )
                      ],
                    )
                )

              ),
            ),
          );
        }
    );
  }

  unassignCourse(List<Map<StudentBySectionIdModel, bool>> filteredStudentList) {

  }
}
