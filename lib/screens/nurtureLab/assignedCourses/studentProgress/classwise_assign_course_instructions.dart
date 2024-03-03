import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/studentProgress/get_students_by_course.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/student_progress_details_provider.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:intl/intl.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClassAssignCourseInstructions extends StatefulWidget {
  final String courseId, gradeId;
  final CourseModel course;
  final List<Map<StudentBySectionIdModel, bool>> studentList;
  final bool selectAll;
  final Function assignedStudentCallback;

  const ClassAssignCourseInstructions({
    required this.studentList,
    required this.courseId,
    required this.gradeId,
    required this.selectAll,
    required this.course,
    required this.assignedStudentCallback,
    super.key
  });

  @override
  State<ClassAssignCourseInstructions> createState() =>
      _ClassAssignCourseInstructionsState();
}

class _ClassAssignCourseInstructionsState extends State<ClassAssignCourseInstructions> {
  DateTime? selectedCheckInDate;
  bool assignTapped = false;
  TextEditingController dueDateController = TextEditingController();
  TextEditingController viewDateController = TextEditingController();
  TextEditingController teachersInstructionsController = TextEditingController();

  Future<DateTime?> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );

    return picked;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StudentProgressDetailsProvider>(
        builder: (context, value, child) =>
            Scaffold(
              backgroundColor: Colors.white,
              body: SafeArea(
                child: NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) =>
                  [getBackButtonSliverAppBar(context, 'Assign Course')],
                  body: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const SizedBox(height: 15),
                        TextFormField(
                          controller: viewDateController,
                          readOnly: true,
                          decoration: bottomSheetTextInputDecoration.copyWith(
                              suffixIcon: const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: ImageIcon(
                                  AssetImage('assets/icons/calendar.png'),
                                  color: Color.fromRGBO(21, 22, 23, 0.5),
                                ),
                              ),
                              suffixIconConstraints: const BoxConstraints(maxWidth: 60),
                              hintText: 'Due Date',
                              hintStyle: setTextStyle(16, FontWeight.w400,
                                  const Color.fromRGBO(21, 22, 23, 0.5))),
                          onTap: () async {
                            await _selectDate(context).then((date) {
                              if (date != null) {
                                viewDateController.text = DateFormat('dd-MM-yyyy').format(date);
                                dueDateController.text = DateFormat('yyyy-MM-dd').format(date);
                                selectedCheckInDate = date;
                              }
                              setState(() {});
                            });
                          },
                        ),
                        const SizedBox(height: 15),
                        TextFormField(
                          controller: teachersInstructionsController,
                          decoration: bottomSheetTextInputDecoration.copyWith(
                            hintText: 'Teacher\'s instructions',
                            hintStyle: setTextStyle(
                              16,
                              FontWeight.w400,
                              const Color.fromRGBO(21, 22, 23, 0.5),
                            ),
                          ),
                          maxLines: 8,
                          onChanged: (val) {
                            setState(() {

                            });
                            // debugPrint('here ${teachersInstructionsController.text}');
                          },
                        ),
                        const Expanded(child: SizedBox()),
                        Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 30, vertical: 30),
                            child: yellowRoundedButton(
                                (dueDateController.text.isNotEmpty && teachersInstructionsController.text.isNotEmpty) ?
                                    () async{
                                  assignTapped = true;
                                  setState(() {});
                                  bool failFlag = false;
                                  for (var student in widget.studentList) {
                                    if ((student[student.keys.first] ?? false) || widget.selectAll) {
                                      updateStudentsWithAssignedCourse(
                                          widget.courseId,
                                          dueDateController.text,
                                          teachersInstructionsController.text,
                                          student.keys.first.studentDetailsModel!.id,
                                          true).then((val){
                                        if(val.toString().toLowerCase() == 'failed') {
                                          failFlag = true;
                                        }
                                        // debugPrint('########### $val');
                                      });
                                      if(failFlag) break;
                                    }
                                  }
                                  if(failFlag){
                                    assignTapped = true;
                                    setState(() {});
                                    showSnackbar(context, 'Could not assign courses to students right now.\nPlease try again!');
                                  } else{
                                    await Future.delayed(const Duration(seconds: 1));
                                    await context.read<StudentProgressDetailsProvider>().getStudents(widget.courseId, widget.gradeId);
                                    widget.assignedStudentCallback();
                                    assignTapped = false;
                                    setState(() {});
                                    Navigator.pop(context);
                                  }
                                } :
                                    () {
                                  showSnackbar(
                                      context, 'Provide due date and teacher\'s instructions!');
                                },
                                'Assign', tapped: assignTapped))
                      ],
                    ),
                  ),
                ),
              ),
            )
    );
  }
}
