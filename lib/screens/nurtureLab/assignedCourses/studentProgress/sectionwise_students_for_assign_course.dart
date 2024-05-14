import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SectionWiseStudentsForAssignCourse extends StatefulWidget {
  final List gradeCard;
  final Function selectedStudentCallbackFunction;
  const SectionWiseStudentsForAssignCourse({required this.gradeCard, required this.selectedStudentCallbackFunction, super.key});

  @override
  State<SectionWiseStudentsForAssignCourse> createState() => _SectionWiseStudentsForAssignCourseState();
}

class _SectionWiseStudentsForAssignCourseState extends State<SectionWiseStudentsForAssignCourse> {
  bool selectAll = false;
  List<Map<StudentBySectionIdModel, bool>> studentList = [];

  @override
  void initState() {
    super.initState();
    selectAll = widget.gradeCard[0];
    for(int i=0; i<widget.gradeCard[3].length; i++) {
      studentList.add({widget.gradeCard[3][i]: false});
    }
  }

  @override
  Widget build(BuildContext context) {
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
              crossAxisAlignment: CrossAxisAlignment.start,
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
                  padding: const EdgeInsets.only(left: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Select All',
                        style: setTextStyle(20, FontWeight.w500),),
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
                  children: studentList.map((student) {
                    if(!(student.keys.first.course?.isActive ?? false)) {
                      return InkWell(
                      onTap: () {
                        setState(() {
                          student[student.keys.first] =
                          !student[student.keys.first]!;
                        });
                      },
                      child: Container(
                        color: (student[student.keys.first]! || selectAll)? const Color.fromRGBO(248, 248, 248, 1) : Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                    value: selectAll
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
                                      ((student.keys.first.studentDetailsModel?.fName) ?? 'First_N') +
                                          ((student.keys.first.studentDetailsModel?.lName) ?? 'Last_N'),
                                      style: setTextStyle(16, FontWeight.w400),
                                    ),
                                    Text(
                                      student.keys.first.studentDetailsModel?.email ?? '@mail',
                                      style: setTextStyle(12, FontWeight.w300),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                    } else {
                      return const SizedBox.shrink();
                    }
                  }).toList(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
                  child: Text('Already assigned students', style: setTextStyle(18, FontWeight.w700),),
                ),
                Column(
                  children: studentList.map((student) {
                    if(student.keys.first.course?.isActive ?? false) {
                      return InkWell(
                        onTap: () {
                          // setState(() {
                          //   student[student.keys.first] =
                          //   !student[student.keys.first]!;
                          // });
                        },
                        child: Container(
                          color: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 20),
                                child: Row(
                                  children: [
                                    // Checkbox(
                                    //     value: checkbox
                                    //         ? true
                                    //         : student[student.keys.first],
                                    //     shape: RoundedRectangleBorder(
                                    //       borderRadius: BorderRadius.circular(5),
                                    //     ),
                                    //     activeColor: appColorYellow,
                                    //     onChanged: (val) {
                                    //       setState(() {
                                    //         student[student.keys.first] = val!;
                                    //       });
                                    //     }
                                    // ),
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
                                          ((student.keys.first.studentDetailsModel?.fName) ?? 'First_N') +
                                              ((student.keys.first.studentDetailsModel!.lName) ?? 'Last_N'),
                                          style: setTextStyle(16, FontWeight.w400),
                                        ),
                                        Text(
                                          student.keys.first.studentDetailsModel?.email ?? '@mail',
                                          style: setTextStyle(12, FontWeight.w300),
                                        ),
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
                              ),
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
                    } else {
                      return const SizedBox.shrink();
                    }
                  }).toList(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  child: yellowRoundedButton(
                          () {
                            List selectedStudent = [];
                            List unselectedStudents = [];
                            for(int i=0; i<studentList.length; i++) {
                              if(((studentList[i][studentList[i].keys.first] == true) || selectAll) && !(studentList[i].keys.first.course?.isActive ?? false)) {
                                selectedStudent.add(studentList[i].keys.first.studentDetailsModel?.id);
                              } else if(!(studentList[i].keys.first.course?.isActive ?? false)) {
                                unselectedStudents.add(studentList[i].keys.first.studentDetailsModel?.id);
                              }
                            }
                            widget.selectedStudentCallbackFunction(selectedStudent, unselectedStudents);
                            // debugPrint('GG $selectedStudent // $unselectedStudents');
                            Navigator.pop(context);
                          },
                          'Done'),
                )
              ],
            ),
          ),

        ),
      ),
    );
  }
}
