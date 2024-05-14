import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/studentProgress/get_students_by_course.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StudentProgressViewDetails extends StatefulWidget {
  final String courseId;
  final CourseModel course;
  final GradeModel grade;
  const StudentProgressViewDetails({required this.courseId, required this.course, required this.grade, super.key});

  @override
  State<StudentProgressViewDetails> createState() => _StudentProgressViewDetailsState();
}

class _StudentProgressViewDetailsState extends State<StudentProgressViewDetails> {

  List<StudentBySectionIdModel> studentsList = [];
  bool studentsFetched = false;

  @override
  void initState() {
    super.initState();
    getStudentsBySectionAndCourse(widget.grade.id, widget.courseId).then((value) {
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
                      Text(widget.grade.gradeName, style: setTextStyle(18, FontWeight.w500, appColorYellow),)
                    ],
                  ),
                  studentsList.isEmpty?
                  Center(child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text('No students assigned!', style: setTextStyle(15, FontWeight.w400)),
                  ),):
                  Column(
                      children: studentsList.map((student) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              (student.studentDetailsModel?.photograph != null)?
                              CircleAvatar(
                                minRadius: 25,
                                maxRadius: 25,
                                foregroundImage: NetworkImage(
                                    Constants.capricsUploadsAPI + (student.studentDetailsModel?.photograph ?? 'file')),
                              ):
                              const CircleAvatar(
                                minRadius: 25,
                                maxRadius: 25,
                                foregroundImage: AssetImage('assets/images/course.png'),
                              ),
                              const SizedBox(width: 10,),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('${student.studentDetailsModel?.fName ?? 'First_N'} ${student.studentDetailsModel?.lName ?? 'Last_N'}', style: setTextStyle(16, FontWeight.w400),),
                                        // Container(
                                        //   decoration: BoxDecoration(
                                        //     borderRadius: BorderRadius.circular(26),
                                        //     color: appColorOrange,
                                        //   ),
                                        //   padding: const EdgeInsets.symmetric(horizontal: 8),
                                        //   child: Text(fetchStatusText(studentsList.indexOf(student)%3), style: setTextStyle(12, FontWeight.w500, Colors.white),),
                                        // ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text('Assigned on: ${DateFormat('dd-MM-yyyy').format(DateTime.parse(student.course?.assignedAt ?? '1990-01-01'))}', style: setTextStyle(12, FontWeight.w500),),
                                        Text('Due date: ${DateFormat('dd-MM-yyyy').format(DateTime.parse(student.course?.dueDate ?? '1990-01-01'))}', style: setTextStyle(12, FontWeight.w500),),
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
