import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/studentProgress/grade_details.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

import '../models/courseModels/course.dart';
import '../models/categoryModels/course_category.dart';

class StudentGradesCardGrid extends StatefulWidget {
  final dynamic title, currentBranchId;
  final List<CourseCategoryModel> uniqueCategories;
  final List<CourseModel> courses;

  const StudentGradesCardGrid({
    required this.title,
    required this.currentBranchId,
    required this.uniqueCategories,
    required this.courses,
    super.key
  });

  @override
  State<StudentGradesCardGrid> createState() => _StudentGradesCardGridState();
}

class _StudentGradesCardGridState extends State<StudentGradesCardGrid> {
  late Future getGradesApiCall;
  String selectedGrade = 'All';
  List<String> gradeFilterList = ['All'];

  @override
  void initState() {
    super.initState();
    getGradesApiCall = getGrades();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.title,
              style: setTextStyle(20, FontWeight.w600),
            ),
            PopupMenuButton(
              surfaceTintColor: Colors.white,
              padding: const EdgeInsets.all(0),
              position: PopupMenuPosition.under,
              splashRadius: 0.1,
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      color: const Color.fromRGBO(227, 227, 227, 0.3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.2),
                          width: 1)
                      // shape: BoxShape.circle
                      ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 5, top: 10, bottom: 10),
                    child: Row(
                      children: [
                        Text(
                          selectedGrade,
                          style: setTextStyle(14, FontWeight.w400,
                              const Color.fromRGBO(21, 22, 23, 0.7)),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 20,
                        )
                      ],
                    ),
                  )),
              onSelected: (val) {
                setState(() {
                  selectedGrade = val;
                });
              },
              itemBuilder: (context) {
                return gradeFilterList.map((subject) {
                  return PopupMenuItem(
                      height: 40,
                      value: subject,
                      child: Text(
                        subject,
                        style: setTextStyle(14.0, FontWeight.w400),
                      ));
                }).toList();
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
        FutureBuilder(
            future: getGrades(), // getGrades(context, widget.currentBranchId),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Center(
                  child: Text('Failed to load grades!'),
                );
              } else if (!snapshot.hasData) {
                return Center(
                  child: CircularProgressIndicator(color: appColorYellow,),
                );
              } else {
                List<GradeModel> gradesList = snapshot.data!;
                List<GradeModel> filteredList = [...gradesList];
                // debugPrint('grades list length: ${gradesList.length} // ${snapshot.data.length}');
                if (selectedGrade != 'All') {
                  filteredList.removeWhere(
                      (element) => element.gradeName != selectedGrade);
                }
                return 
                  filteredList.isNotEmpty?
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredList.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.9
                    ),
                    itemBuilder: (context, index) {
                      if (!gradeFilterList.contains(gradesList[index].gradeName)) {
                        gradeFilterList.add(gradesList[index].gradeName);
                      }
                      gradeFilterList.sort();
                      GradeModel grade = filteredList[index];
                      // if(selectedGrade)
                      return GestureDetector(
                        onTap: () {
                          List<CourseCategoryModel> assignedCategories = [];
                          for(var category in widget.uniqueCategories) {
                            if(category.isAssignedToStudents){
                              assignedCategories.add(category);
                            }
                          }
                          if(assignedCategories.isNotEmpty) {
                            nextScreen(
                              context,
                              GradeDetails(grade, uniqueCategories: assignedCategories, courses: widget.courses,));
                          } else {
                            showSnackbar(context, 'No category is assigned for the following section!');
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: getColorLight(index)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      grade.gradeName,
                                      style: setTextStyle(16, FontWeight.w600),
                                    ),
                                    // CircleAvatar(
                                    //   // radius: 28,
                                    //   child: Padding(
                                    //     padding: const EdgeInsets.all(6),
                                    //     child: Text(
                                    //         grade.sectionName.toString(),
                                    //         textAlign: TextAlign.center,
                                    //         style: setTextStyle(14, FontWeight.w600),
                                    //     ),
                                    //   )
                                    // ),

                                  ],
                                ),
                                Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: getColorDark(index),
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
                                      grade.sectionName.toString(),
                                      textAlign: TextAlign.center,
                                      style: setTextStyle(14, FontWeight.w600),
                                    )),
                                Text(
                                  '${grade.studentCount} Students',
                                  style: setTextStyle(16, FontWeight.w400),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }):
                  const Text('No grades available!');
              }
            }),
      ],
    );
  }

  getColorLight(index) {
    Color color = Colors.red;
    switch (index % 4) {
      case 0:
        color = appColorPinkGreenLight;
        break;
      case 1:
        color = appColorBabyPinkLight;
        break;
      case 2:
        color = appColorYellowGreenLight;
        break;
      case 3:
        color = appColorSeaBlueLight;
        break;
    }
    return color;
  }

  getColorDark(index) {
    Color color = Colors.red;
    switch (index % 4) {
      case 0:
        color = appColorPinkGreenDark;
        break;
      case 1:
        color = appColorBabyPinkDark;
        break;
      case 2:
        color = appColorYellowGreenDark;
        break;
      case 3:
        color = appColorSeaBlueDark;
        break;
    }
    return color;
  }
}
