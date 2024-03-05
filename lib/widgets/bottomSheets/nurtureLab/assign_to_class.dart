import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/studentProgress/sectionwise_students_for_assign_course.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/studentProgress/get_students_by_course.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

DateTime? selectedDueDate;
TextEditingController dueDateController = TextEditingController();
TextEditingController viewDateController = TextEditingController();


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

showAssignToClassBottomSheet(context, gradeId, courseId, courseName, bundleId) async{
  List<GradeModel> grades = [];
  List sectionCards = [];
  List selectedStudentList = [];
  dueDateController.text = '';
  viewDateController.text = '';
  final formKey = GlobalKey<FormState>();
  bool atLeastOneStudentSelected = true;
  TextEditingController teachersInstructionsController = TextEditingController();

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
  grades = await getGrades();
  grades = grades.where((element) => element.gradeId == gradeId).toList();
  for(var grade in grades) {
    for(var assign in Constants.sections) {
      if(assign.keys.first == bundleId && assign.values.first.sectionId?.id == grade.id && (assign.values.first.assignCourse ?? false)) {
        await getStudentsBySectionAndCourse(grade.id, courseId).then((value) {
          if(value.isNotEmpty) {
            sectionCards.add([false, grade.id, grade.sectionName, value]);
          }
        });
        break;
      }
    }

  }
  debugPrint('sectionCards  // $sectionCards');
  debugPrint('grades $grades');
  Navigator.pop(context);
  showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          selectedStudentListCallback(selectedStudents, unselectedStudents) {
            selectedStudentList = [...selectedStudentList, ...selectedStudents];
            for(var id in unselectedStudents) {
              if(selectedStudentList.contains(id)) {
                selectedStudentList.remove(id);
              }
            }
            setState(() {});
          }
          return Form(
            key: formKey,
            child: Padding(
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
                            const SizedBox(height: 15),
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
                                        childAspectRatio: 1.3
                                      ),
                                      itemBuilder: (context, index) {
                                        int stat = getAssignedStatus(sectionCards[index][3]);
                                        if(stat == 2){
                                          sectionCards[index][0] = true;
                                        }
                                        return GestureDetector(
                                          onTap: () {
                                            nextScreen(context, SectionWiseStudentsForAssignCourse(gradeCard: sectionCards[index], selectedStudentCallbackFunction: selectedStudentListCallback,));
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
                                                              borderRadius: BorderRadius.circular(10),
                                                              color: index%2==0? const Color.fromRGBO(169, 249, 192, 1): const Color.fromRGBO(157, 214, 255, 1),
                                                              boxShadow: [
                                                                BoxShadow(
                                                                    color: Colors.grey.withOpacity(0.4),
                                                                    offset: const Offset(0, 1),
                                                                    blurRadius: 20,
                                                                    spreadRadius: 1
                                                                )
                                                              ]
                                                          ),
                                                          padding: const EdgeInsets.all(6),
                                                          child: Text(
                                                            sectionCards[index][2],
                                                            textAlign: TextAlign.center,
                                                            style: setTextStyle(13, FontWeight.w600),
                                                          )),
                                                      // Container(
                                                      //   decoration: BoxDecoration(
                                                      //     shape: BoxShape.circle,
                                                      //     color: index%2==0? const Color.fromRGBO(169, 249, 192, 1): const Color.fromRGBO(157, 214, 255, 1)
                                                      //   ),
                                                      //   child: Padding(
                                                      //     padding: const EdgeInsets.all(8.0),
                                                      //     child: Text(sectionCards[index][2], style: setTextStyle(13, FontWeight.w600),),
                                                      //   ),
                                                      // )
                                                    ],
                                                  ),

                                                  Text('${sectionCards[index][3].length} ${sectionCards[index][3].length>1? 'Students': 'Student'}', style: setTextStyle(17, FontWeight.w400),),
                                                  const SizedBox(height: 10,),
                                                  Container(
                                                    width: double.maxFinite,
                                                    decoration: BoxDecoration(
                                                      color: stat==0?
                                                      const Color.fromRGBO(243, 93, 111, 1):
                                                      stat==2? const Color.fromRGBO(46, 198, 91, 1): appColorYellow,
                                                      borderRadius: BorderRadius.circular(30)
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                                      child: Text(
                                                        stat==0? 'Yet to assign': stat==2? 'Assigned' : 'Partially Assigned',
                                                        // getAssignedStatus(sectionCards[index][3]) == 0,
                                                        style: setTextStyle(12, FontWeight.w600, Colors.white),
                                                        textAlign: TextAlign.center,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                  ),
                                  if(!atLeastOneStudentSelected)
                                    Text('Select at least one student from above grades', style: setTextStyle(12, FontWeight.w400, const Color.fromRGBO(240, 41, 41, 1)),),
                                  const SizedBox(height: 15,),
                                  TextFormField(
                                    controller: viewDateController,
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
                                      hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5)),
                                    ),
                                    onTap: ()async{
                                      await _selectDate(context).then((date){
                                        if (date!= null){
                                          viewDateController.text = DateFormat('dd-MM-yyyy').format(date);
                                          dueDateController.text = DateFormat('yyyy-MM-dd').format(date);
                                          selectedDueDate = date;
                                        }
                                      });
                                    },
                                    validator: (val) {
                                      if(val!.isEmpty) {
                                        return 'Due date is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 15,),
                                  TextFormField(
                                    controller: teachersInstructionsController,
                                    decoration: bottomSheetTextInputDecoration.copyWith(
                                        hintText: 'Teacher\'s instructions',
                                        hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5),),
                                    ),
                                    maxLines: 5,
                                    onChanged: (val) {
                                      setState((){
                                      });
                                    },
                                    validator: (val) {
                                      if(val!.isEmpty) {
                                        return 'Teacher\'s instructions are required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 15,),
                                  bottomSheetsButton(context, 'Assign',sectionCards.isEmpty? null:  () {
                                    List finalSelectedList = [...selectedStudentList];
                                    bool atLeastOneCardSelected =false;
                                    for(var sectionCard in sectionCards) {
                                      atLeastOneCardSelected = (atLeastOneCardSelected || sectionCard[0]);
                                      if(sectionCard[0]) {
                                        for(StudentBySectionIdModel student in sectionCard[3]) {
                                          if(!(student.course?.isActive ?? false)) {
                                            finalSelectedList.add(student.studentDetailsModel?.id);
                                          }
                                        }
                                      }
                                    }
                                    debugPrint('!!! selectedStudentList $finalSelectedList');
                                    if(finalSelectedList.isNotEmpty) {
                                      setState((){atLeastOneStudentSelected = true;});
                                    } else {
                                      setState((){atLeastOneStudentSelected = false;});
                                    }

                                    if(formKey.currentState!.validate() && atLeastOneStudentSelected) {
                                      debugPrint('!@# selectedStudentList $finalSelectedList');
                                      for(var id in finalSelectedList) {
                                        updateStudentsWithAssignedCourse(
                                            courseId,
                                            dueDateController.text,
                                            teachersInstructionsController.text,
                                            id,
                                            true);
                                      }
                                      Navigator.pop(context);
                                    }
                                    // if((finalSelectedList.isEmpty && !atLeastOneCardSelected) || dueDateController.text.isEmpty || teachersInstructionsController.text.isEmpty) {
                                    //   debugPrint('11!@# selectedStudentList $finalSelectedList');
                                    //   if(finalSelectedList.isEmpty && !atLeastOneCardSelected) {
                                    //     debugPrint('in if');
                                    //     // showSnackbar(context, 'Select at least one student from above grades!');
                                    //   } else if(dueDateController.text.isEmpty) {
                                    //     debugPrint('in else if');
                                    //     // showSnackbar(context, 'Due date is required!');
                                    //   } else {
                                    //     debugPrint('in else');
                                    //     // showSnackbar(context, 'Teacher\'s instructions are required!');
                                    //   }
                                    // } else {
                                    //
                                    // }
                                  }),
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
            ),
          );
        },
      )
  );
}

getAssignedStatus(List<StudentBySectionIdModel> sectionCard) {
  int assignStatus = 0;
  int count =0;
  for(StudentBySectionIdModel student in sectionCard) {
    if(student.course?.isActive ?? false) {
      count++;
    }
  }
  if(count==0 ) {
    assignStatus = 0;
  }
  else if(count == sectionCard.length && sectionCard.isNotEmpty) {
    assignStatus = 2;
  }
  else {
    assignStatus = 1;
  }
  return assignStatus;
}