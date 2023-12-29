import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/screens/nurtureLab/studentProgress/classwise_assign_course_instructions.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_students_by_course.dart';
import 'package:caprics/stateManagementModel/student_progress_details_model.dart';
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
  final String courseId;
  final CourseModel course;
  final String gradeId;

  const ClassAssignCourseStudentList(
      {required this.courseId, required this.course, required this.gradeId, super.key});

  @override
  State<ClassAssignCourseStudentList> createState() =>
      _ClassAssignCourseStudentListState();
}

class _ClassAssignCourseStudentListState extends State<ClassAssignCourseStudentList> with TickerProviderStateMixin {
  late TabController tabController;
  bool unassignedSelectAll = false;
  bool assignedSelectAll = false;
  List<Map<StudentByCourseModel, bool>> studentList = [];
  bool studentsFetched = true;
  int currentTab = 0;
  late StudentProgressDetailsModel studentProgressProvider;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    studentProgressProvider =  Provider.of<StudentProgressDetailsModel>(context, listen: false);
    studentProgressProvider.getStudents(widget.courseId, widget.gradeId);
  }

  @override
  Widget build(BuildContext context) {
    studentList = context.watch<StudentProgressDetailsModel>().studentListGetter;
    List<Map<StudentByCourseModel, bool>> filteredStudentList = [];
    for (Map<StudentByCourseModel, bool> student in studentList) {
      if (((student.keys.first.course?.isActive) ?? false) && currentTab == 0) {
        filteredStudentList.add(student);
      } else if (!((student.keys.first.course?.isActive) ?? false) &&
          currentTab == 1) {
        filteredStudentList.add(student);
      }
    }
    // debugPrint('filtered stud: $filteredStudentList');

    return Consumer<StudentProgressDetailsModel>(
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
                body: studentsFetched ?
                SingleChildScrollView(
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
                                  currentTab == 0? unassignedSelectAll = false : assignedSelectAll = false;
                                  // assignedSelectAll = false;
                                  // unassignedSelectAll = false;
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
                        const Center(child: Text('No students available!'),) :
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: TextFormField(
                                decoration: textInputDecoration.copyWith(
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
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 25),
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
                                children: filteredStudentList.map((student) {
                                  return InkWell(
                                    onTap: () {
                                      setState(() {
                                        student[student.keys.first] =
                                        !student[student.keys.first]!;
                                        // student[0] = !student[0];
                                      });
                                    },
                                    child: Container(
                                      color: (student[student.keys.first]! || unassignedSelectAll)? const Color.fromRGBO(248, 248, 248, 1) : Colors.transparent,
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
                                              (student.keys.first.studentUserId?.profilePic !=
                                                  null) ?
                                              CircleAvatar(
                                                minRadius: 25,
                                                maxRadius: 25,
                                                foregroundImage: NetworkImage(
                                                    Constants.capricsUploadsAPI +
                                                        (student.keys.first.studentUserId
                                                            ?.profilePic ?? 'file')),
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
                                                    ((student.keys.first.studentUserId!.fName) ?? '') +
                                                      ((student.keys.first.studentUserId!.lName) ?? ''),
                                                    style: setTextStyle(16, FontWeight.w400),
                                                  ),
                                                  Text(
                                                    student.keys.first.studentUserId!.email ?? '',
                                                    style: setTextStyle(12, FontWeight.w300),
                                                  ),
                                                  if(currentTab == 0)
                                                  Row(
                                                    children: [
                                                      Text('Due date: ', style: setTextStyle(12, FontWeight.w600),),
                                                      Text(
                                                        DateFormat('yyyy-MM-dd').format(DateTime.parse(student.keys.first.course?.dueDate ?? '')),
                                                        style: setTextStyle(12, FontWeight.w300),
                                                          // student.keys.first.course?.dueDate ?? ''
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                          if(currentTab == 0)
                                            IconButton(
                                                onPressed: () {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return AlertDialog(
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
                                  for (var student in filteredStudentList) {
                                    if (student[student.keys.first] ?? false) {
                                      selectedAtLeastOne = true;
                                      break;
                                    }
                                  }
                                  if(selectedAtLeastOne || assignedSelectAll){
                                    debugPrint('###########');
                                    bool failFlag = false;
                                    for (var student in filteredStudentList) {
                                      if ((student[student.keys.first] ?? false) || assignedSelectAll) {
                                        updateStudentsWithAssignedCourse(
                                            widget.courseId,
                                            (student.keys.first.course?.dueDate ?? ''),
                                            (student.keys.first.course?.teacherInstruction ?? ''),
                                            student.keys.first.studentUserId!.id,
                                            false
                                        ).then((val){
                                          if(val.toString().toLowerCase() == 'failed') {
                                            failFlag = true;
                                          }
                                          debugPrint('########### $val');
                                        });
                                        if(failFlag) break;
                                      }
                                    }
                                    if(failFlag){
                                      showSnackbar(context, 'Could not assign courses to students right now.\nPlease try again!');
                                    } else{
                                      await Future.delayed(const Duration(seconds: 1));
                                      await context.read<StudentProgressDetailsModel>().getStudents(widget.courseId, widget.gradeId);
                                      // setState(() {});
                                      // nextScreenReplacement(context, ClassAssignCourseStudentList(courseId: '656ec8e1a6112bf4b2217690', course: widget.course,));

                                      // nextScreenReplacement(context, StudentProgressViewDetails(courseId: widget.courseId, course: widget.course,));
                                    }
                                  }
                                  else{
                                    showSnackbar(context, 'Please select at least one student!');
                                  }
                                  // unassignCourse(filteredStudentList):
                                }, 'Unassign'):
                                yellowRoundedButton(() {
                                  bool selectedAtLeastOne = false;
                                  for (var student in filteredStudentList) {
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
                                        gradeId: widget.gradeId,
                                        course: widget.course,
                                        selectAll: unassignedSelectAll,
                                      )
                                  ) :
                                  showSnackbar(context, 'Please select at least one student!');
                                }, 'Next')
                            )
                          ],
                        )
                      ],
                    )
                  // FutureBuilder(
                  //     future: studentByCoursePost,
                  //     builder: (context, snapshot) {
                  //       if(snapshot.hasError) {
                  //         return const Center(child: Text('Failed to load students!'));
                  //       }
                  //       else if(!snapshot.hasData){
                  //         return const Center(child: CircularProgressIndicator());
                  //       }
                  //       else{
                  //         // List<StudentByCourseModel> students = snapshot.data;
                  //         // studentsList = [];
                  //
                  //
                  //       }
                  //     }
                  // )
                ) :
                const Center(child: CircularProgressIndicator(),),

              ),
            ),
          );
        }

    );
  }

  unassignCourse(List<Map<StudentByCourseModel, bool>> filteredStudentList) {

  }
}
