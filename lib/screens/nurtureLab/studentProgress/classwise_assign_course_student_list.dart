import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/screens/nurtureLab/studentProgress/classwise_assign_course_instructions.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_students_by_course.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class ClassAssignCourseStudentList extends StatefulWidget {
  final String courseId;
  const ClassAssignCourseStudentList({required this.courseId, super.key});

  @override
  State<ClassAssignCourseStudentList> createState() => _ClassAssignCourseStudentListState();
}

class _ClassAssignCourseStudentListState extends State<ClassAssignCourseStudentList> {
  bool selectAll = false;
  List<Map<StudentByCourseModel, bool>> studentsList = [];
  // [
  //   [false, 'assets/images/course.png', 'Student 1', 'student1@gmai.com'],
  //   [false, 'assets/images/course.png', 'Student 2', 'student2@gmai.com'],
  //   [false, 'assets/images/course.png', 'Student 3', 'student3@gmai.com'],
  //   [false, 'assets/images/course.png', 'Student 4', 'student4@gmai.com'],
  //   [false, 'assets/images/course.png', 'Student 5', 'student5@gmai.com'],
  //   [false, 'assets/images/course.png', 'Student 6', 'student6@gmai.com'],
  //   [false, 'assets/images/course.png', 'Student 7', 'student7@gmai.com'],
  //   [false, 'assets/images/course.png', 'Student 8', 'student8@gmai.com'],
  //   [false, 'assets/images/course.png', 'Student 9', 'student9@gmai.com'],
  // ];
  bool studentsFetched = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getStudentsByCourse(widget.courseId).then((value) {
      for (var element in value) {
        if((element.course?.isActive) ?? false){
          studentsList.add({element: true});
        } else {
          studentsList.add({element: false});
        }
      }
      studentsFetched = true;
      setState(() {

      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(
                context, 'Assign Course')
          ],
          body: studentsFetched ?
          SingleChildScrollView(
            child: Column(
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
                      Text('Select All', style: setTextStyle(20, FontWeight.w500),),
                      Checkbox(
                        value: selectAll,
                        activeColor: appColorYellow,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.padded,
                        onChanged: (val) {
                          setState(() {
                            selectAll = val!;
                          });
                        },
                      )
                    ],
                  ),
                ),
                Column(
                    children: studentsList.map((student) {
                      return InkWell(
                        onTap: () {
                          setState(() {
                            student[student.keys.first] = !student[student.keys.first]!;
                            // student[0] = !student[0];
                          });
                        },
                        child: Container(
                          color: (student[student.keys.first]! || selectAll)? const Color.fromRGBO(248, 248, 248, 1): Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              Checkbox(
                                  value: selectAll? true: student[student.keys.first],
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
                              CircleAvatar(
                                minRadius: 25,
                                maxRadius: 25,
                                foregroundImage: NetworkImage(
                                    Constants.capricsUploadsAPI + (student.keys.first.studentUserId?.profilePic ?? 'file')),
                              ),
                              const SizedBox(width: 10,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(((student.keys.first.studentUserId!.fName) ?? '') + ((student.keys.first.studentUserId!.lName) ?? '') , style: setTextStyle(16, FontWeight.w400),),
                                  Text(student.keys.first.studentUserId!.email ?? '', style: setTextStyle(12, FontWeight.w300),),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    }).toList()
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 30),
                    child:  yellowRoundedButton((){
                      bool selectedAtLeastOne = false;
                      for(var student in studentsList){
                        if(student[student.keys.first] ?? false){
                          selectedAtLeastOne = true; break;
                        }
                      }
                      (selectedAtLeastOne || selectAll)?
                      nextScreen(
                          context,
                          ClassAssignCourseInstructions(studentsList: studentsList, courseId: widget.courseId, selectAll: selectAll,)
                      ):
                      showSnackbar(context, 'Please select at least one student!');
                      }, 'Next')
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
          ):
          const Center(child: CircularProgressIndicator(),),

        ),
      ),
    );
  }
}
