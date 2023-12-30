import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/screens/nurtureLab/studentProgress/classwise_assign_course_student_list.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_grades.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_students_by_course.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

List courses = [
  ['50 Students', false, '1A', 0, '21 Nov 2023'],
  ['20 Students', false, '2B', 2, '21 Nov 2023'],
  ['18 Students', false, '2A', 1, '21 Nov 2023'],
  ['3 Students', false, '1C', 2, '21 Nov 2023'],
];
DateTime? selectedCheckInDate;
TextEditingController dueDate = TextEditingController();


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

showAssignToClassBottomSheet(context, courseId, currentBranchId, courseName) async{
  List<GradeModel> grades = [];
  List uniqueSectionIds = [];
  List sectionCards = [];
  List<StudentByCourseModel> students = [];
  showModalBottomSheet(
      context: context,
      builder: (context) => SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: CircularProgressIndicator(color: appColorYellow,),
            ),
          ],
        ),
      )
  );
  grades = await getGrades(context, currentBranchId);
  students = await getStudentsByCourse(courseId);
  await getStudentsByCourse(courseId).then((value) {
    for(var student in value){
      if(!uniqueSectionIds.contains(student.studentSectionId)) {
        uniqueSectionIds.add(student.studentSectionId);
      }
    }

    for(var grade in grades) {
      List<StudentByCourseModel> studentList = [];
      for(var student in value) {
        if(grade.id == student.studentSectionId) {
          studentList.add(student);
        }
      }
      if(uniqueSectionIds.contains(grade.id)){
        sectionCards.add([false, grade.id, grade.sectionName, studentList]);
      }
    }
  });
  // for (var student in students) {
  //   if (!uniqueSectionIds.contains(student.studentSectionId)) {
  //     uniqueSectionIds.add(student.studentSectionId);
  //     // for(var grade in grades) {
  //     //   if(grade.id == student.studentSectionId) {
  //     //     // sectionCards.add([false, student.studentSectionId, grade.sectionName]);
  //     //
  //     //   }
  //     // }
  //   }
  // }
  // for (var uniqueSectionId in uniqueSectionIds) {
  //   List<StudentByCourseModel> studentList = [];
  //   for (var student in students) {
  //     if (uniqueSectionId == student.studentSectionId) {
  //       studentList.add(student);
  //     }
  //     sectionCards
  //         .add([false, student.studentSectionId, grade.sectionName, student]);
  //     uniqueSectionIds.add(student.studentSectionId);
  //   }
  // }
  debugPrint('sectionCards  // $sectionCards');
  debugPrint('grades $grades // $uniqueSectionIds');
  Navigator.pop(context);
  showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
            child: SingleChildScrollView(
              child: SizedBox(
                  width: double.maxFinite,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        top: -35,
                        right: 15,
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Icons.close,
                            size: 35,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon: SvgPicture.asset(
                                        'assets/icons/backArrow.svg',
                                        height: 18,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Assign to Class',
                                    style: setTextStyle(20, FontWeight.w600),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Divider(),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(courseName, style: setTextStyle(16, FontWeight.w600),),
                                const SizedBox(height: 10,),
                                GridView.builder(
                                    shrinkWrap: true,
                                    itemCount: sectionCards.length,
                                    physics: const NeverScrollableScrollPhysics(),
                                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 15,
                                      mainAxisSpacing: 10,
                                      childAspectRatio: 1.2
                                    ),
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {

                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: index%2==0? const Color.fromRGBO(230, 255, 233, 1) : const Color.fromRGBO(217, 249, 255, 1),
                                            borderRadius: BorderRadius.circular(16)

                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 4),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Checkbox(
                                                        value: sectionCards[index][0],
                                                        activeColor: appColorYellow,
                                                        side: BorderSide(color: appColorYellow),
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(5),
                                                        ),
                                                        materialTapTargetSize:
                                                        MaterialTapTargetSize.shrinkWrap,
                                                        visualDensity:
                                                        const VisualDensity(horizontal: -4.0),
                                                        onChanged: (val) {
                                                          setState(() {
                                                            sectionCards[index][0] = val!;
                                                          });
                                                        }),
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: index%2==0? const Color.fromRGBO(169, 249, 192, 1): const Color.fromRGBO(157, 214, 255, 1)
                                                      ),
                                                      child: Padding(
                                                        padding: const EdgeInsets.all(8.0),
                                                        child: Text(sectionCards[index][2], style: setTextStyle(13, FontWeight.w600),),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Text('${sectionCards[index][3].length} ${sectionCards[index][3].length>1? 'Students': 'Student'}', style: setTextStyle(17, FontWeight.w400),),
                                                const SizedBox(height: 10,),
                                                Container(
                                                  width: double.maxFinite,
                                                  decoration: BoxDecoration(
                                                    color: courses[index][3]==0? const Color.fromRGBO(243, 93, 111, 1): courses[index][3]==1? const Color.fromRGBO(46, 198, 91, 1): appColorYellow,
                                                    borderRadius: BorderRadius.circular(30)
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                                    child: Text(
                                                      courses[index][3]==0? 'Yet to assign': courses[index][3]==1? 'Assigned' : 'Partially Assigned',
                                                      style: setTextStyle(12, FontWeight.w600, Colors.white),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 5,),
                                                Align(
                                                  alignment: AlignmentDirectional.centerEnd,
                                                  child: Text(courses[index][4], style: setTextStyle(8, FontWeight.w400),),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                ),
                                const SizedBox(height: 15,),
                                TextFormField(
                                  controller: dueDate,
                                  readOnly: true,
                                  decoration: bottomSheetTextInputDecoration.copyWith(
                                    suffixIcon: const Padding(
                                      padding:  EdgeInsets.symmetric(horizontal: 15),
                                      child: ImageIcon(AssetImage('assets/icons/calendar.png'), color: Color.fromRGBO(21, 22, 23, 0.5),),
                                    ),
                                    suffixIconConstraints: const BoxConstraints(
                                      maxWidth: 60
                                    ),
                                    hintText: 'Due Date',
                                    hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5))
                                  ),
                                  onTap: ()async{
                                    await _selectDate(context).then((date){
                                      if (date!= null){
                                        dueDate.text = DateFormat('yyyy-MM-dd').format(date);
                                        selectedCheckInDate = date;
                                      }
                                    });
                                  },
                                ),
                                const SizedBox(height: 15,),
                                TextFormField(
                                  decoration: bottomSheetTextInputDecoration.copyWith(
                                      hintText: 'Teacher\'s instructions',
                                      hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5),),
                                  ),
                                  maxLines: 5,
                                ),
                                const SizedBox(height: 15,),
                                bottomSheetsButton(context, 'Assign', () {}),
                                const SizedBox(height: 10,),
                              ],
                            ),
                          )

                        ],
                      ),
                    ],
                  ),
              ),
            ),
          );
        },
      )
  );
}