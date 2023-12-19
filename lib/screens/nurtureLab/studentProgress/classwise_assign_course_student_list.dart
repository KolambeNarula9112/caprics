import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/nurtureLab/studentProgress/classwise_assign_course_instructions.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_students_by_course.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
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
  List studentsList = [
    [false, 'assets/images/course.png', 'Student 1', 'student1@gmai.com'],
    [false, 'assets/images/course.png', 'Student 2', 'student2@gmai.com'],
    [false, 'assets/images/course.png', 'Student 3', 'student3@gmai.com'],
    [false, 'assets/images/course.png', 'Student 4', 'student4@gmai.com'],
    [false, 'assets/images/course.png', 'Student 5', 'student5@gmai.com'],
    [false, 'assets/images/course.png', 'Student 6', 'student6@gmai.com'],
    [false, 'assets/images/course.png', 'Student 7', 'student7@gmai.com'],
    [false, 'assets/images/course.png', 'Student 8', 'student8@gmai.com'],
    [false, 'assets/images/course.png', 'Student 9', 'student9@gmai.com'],
  ];
  late Future studentByCoursePost;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    studentByCoursePost = getStudentsByCourse(widget.courseId);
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
          body: SingleChildScrollView(
            child: FutureBuilder(
                future: studentByCoursePost,
                builder: (context, snapshot) {
                  if(!snapshot.hasError) {
                    return const Center(child: Text('Failed to load students!'));
                  }
                  else if(!snapshot.hasData){
                    return const Center(child: CircularProgressIndicator());
                  }
                  else{
                    return Column(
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
                                    student[0] = !student[0];
                                  });
                                },
                                child: Container(
                                  color: (student[0] || selectAll)? const Color.fromRGBO(248, 248, 248, 1): Colors.transparent,
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: Row(
                                    children: [
                                      Checkbox(
                                          value: selectAll? true: student[0],
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          activeColor: appColorYellow,
                                          onChanged: (val) {
                                            setState(() {
                                              student[0] = val;
                                            });
                                          }
                                      ),
                                      CircleAvatar(
                                        minRadius: 25,
                                        maxRadius: 25,
                                        foregroundImage: AssetImage(student[1]),
                                      ),
                                      const SizedBox(width: 10,),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(student[2], style: setTextStyle(16, FontWeight.w400),),
                                          Text(student[3], style: setTextStyle(12, FontWeight.w300),),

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
                            child:  yellowRoundedButton((){nextScreen(context, const ClassAssignCourseInstructions());}, 'Next')
                        )
                      ],
                    );
                  }
                }
            )

          ),

        ),
      ),
    );
  }
}
