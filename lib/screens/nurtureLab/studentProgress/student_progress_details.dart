import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_students_by_course.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class StudentProgressViewDetails extends StatefulWidget {
  final String courseId;
  final CourseModel course;
  const StudentProgressViewDetails({required this.courseId, required this.course, super.key});

  @override
  State<StudentProgressViewDetails> createState() => _StudentProgressViewDetailsState();
}

class _StudentProgressViewDetailsState extends State<StudentProgressViewDetails> {

  List<StudentByCourseModel> studentsList = [];
  bool studentsFetched = false;
  // [
  //   ['assets/images/course.png', 'Student 1', 'student1@gmai.com',0],
  //   ['assets/images/course.png', 'Student 2', 'student2@gmai.com',1],
  //   ['assets/images/course.png', 'Student 3', 'student3@gmai.com',2],
  //   ['assets/images/course.png', 'Student 4', 'student4@gmai.com',0],
  //   ['assets/images/course.png', 'Student 5', 'student5@gmai.com',2],
  //   ['assets/images/course.png', 'Student 6', 'student6@gmai.com',1],
  //   ['assets/images/course.png', 'Student 7', 'student7@gmai.com',0],
  //   ['assets/images/course.png', 'Student 8', 'student8@gmai.com',1],
  //   ['assets/images/course.png', 'Student 9', 'student9@gmai.com',2],
  // ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getStudentsByCourse(widget.courseId).then((value) {
      for (var element in value) {
        if((element.course?.isActive) ?? false){
          studentsList.add(element);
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
                context, 'Student Progress')
          ],
          body: studentsFetched?
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(child: Text(widget.course.name  , style: setTextStyle(18, FontWeight.w500), maxLines: 2, overflow: TextOverflow.ellipsis,)),
                      const SizedBox(width: 30,),
                      Text(widget.course.gradeId.name, style: setTextStyle(18, FontWeight.w500, appColorYellow),)
                    ],
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(vertical: 15),
                  //   child: Row(
                  //     children: [
                  //       Expanded(
                  //         child: TextFormField(
                  //           decoration: textInputDecoration.copyWith(
                  //             contentPadding:
                  //             const EdgeInsets.symmetric(horizontal: 20),
                  //             hintText: 'Search...',
                  //             hintStyle: setTextStyle(14, FontWeight.w400),
                  //             suffixIcon: const Padding(
                  //               padding:
                  //               EdgeInsets.only(top: 12, bottom: 12, right: 20),
                  //               child:
                  //               ImageIcon(AssetImage('assets/icons/search.png')),
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //       GestureDetector(
                  //         onTap: () {
                  //
                  //         },
                  //         child: Container(
                  //           decoration: BoxDecoration(
                  //               border: Border.all(
                  //                   color: const Color.fromRGBO(26, 35, 47, 0.05),
                  //                   width: 1),
                  //               borderRadius: BorderRadius.circular(20)),
                  //           height: 50,
                  //           width: 35,
                  //           // padding: EdgeInsets.all(8),
                  //           child: Padding(
                  //             padding: const EdgeInsets.symmetric(horizontal: 5),
                  //             child: Image.asset(
                  //               'assets/icons/filter.png',
                  //               scale: 1.6,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //       GestureDetector(
                  //         onTap: () {
                  //
                  //         },
                  //         child: Container(
                  //           decoration: BoxDecoration(
                  //               border: Border.all(
                  //                   color: const Color.fromRGBO(26, 35, 47, 0.05),
                  //                   width: 1),
                  //               borderRadius: BorderRadius.circular(20)),
                  //           height: 50,
                  //           width: 35,
                  //           // padding: EdgeInsets.all(8),
                  //           child: Padding(
                  //             padding: const EdgeInsets.symmetric(horizontal: 5),
                  //             child: Image.asset(
                  //               'assets/icons/sort.png',
                  //               scale: 1.6,
                  //             ),
                  //           ),
                  //         ),
                  //       )
                  //     ],
                  //   ),
                  // ),
                  Column(
                      children: studentsList.map((student) {
                        final dayOfTheWeek = DateFormat('EEEE').format(DateTime.parse((student.course?.assignedAt) ?? (DateFormat('yyyy-MM-dd').format(DateTime.now()))));
                        final assignedDays = (DateTime.now()).difference(DateTime.parse((student.course?.assignedAt) ?? (DateFormat('yyyy-MM-dd').format(DateTime.now())))).inDays;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              (student.studentUserId?.profilePic != null)?
                              CircleAvatar(
                                minRadius: 25,
                                maxRadius: 25,
                                foregroundImage: NetworkImage(
                                    Constants.capricsUploadsAPI + (student.studentUserId?.profilePic ?? 'file')),
                              ):
                              const CircleAvatar(
                                minRadius: 25,
                                maxRadius: 25,
                                foregroundImage: AssetImage('assets/images/course.png'),
                              ),
                              const SizedBox(width: 10,),
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text((student.studentUserId?.fName ?? '') + (student.studentUserId?.lName ?? ''), style: setTextStyle(16, FontWeight.w400),),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(26),
                                                color: appColorOrange,
                                              ),
                                              padding: const EdgeInsets.symmetric(horizontal: 8),
                                              child: Text(fetchStatusText(studentsList.indexOf(student)%3), style: setTextStyle(12, FontWeight.w500, Colors.white),),
                                            ),
                                            const SizedBox(width: 10,),
                                            Text('$dayOfTheWeek - ', style: setTextStyle(12, FontWeight.w500),),
                                            Text(assignedDays==0? 'Today': '${assignedDays>1? '$assignedDays days': '$assignedDays day'} ago', style: setTextStyle(12, FontWeight.w500, appColorRed),),
                                          ],
                                        ),

                                        // Flexible(child: SizedBox()),
                                        if((studentsList.indexOf(student)%3)==2)
                                        CircularPercentIndicator(
                                          radius: 13.0,
                                          lineWidth: 3.0,
                                          percent: 0.50,
                                          center: Text("50%", style: setTextStyle(9, FontWeight.w500, appColorGreen),),
                                          progressColor: appColorGreen,
                                          backgroundColor: const Color.fromRGBO(155, 155, 155, 1),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      }).toList()
                  ),

                ],
              ),
            )
          ):
          Center(child: CircularProgressIndicator(color: appColorYellow,),),

        ),
      ),
    );
  }

  fetchStatusText(status) {
    String statusTitle = '';
    switch(status) {
      case 0: statusTitle = 'Not Started';
      break;
      case 1: statusTitle = 'Completed';
      break;
      case 2: statusTitle = 'In progress';
      break;
    }
    return statusTitle;
  }
}
