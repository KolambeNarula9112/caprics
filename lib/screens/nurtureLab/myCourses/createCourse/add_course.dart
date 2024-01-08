import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_duration.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class AddCourse extends StatefulWidget {
  const AddCourse({super.key});

  @override
  State<AddCourse> createState() => _AddCourseState();
}

class _AddCourseState extends State<AddCourse> {
  String selectedGrade = 'Class',
      selectedSubject = 'Subject',
      courseName = 'Course Name',
      modeOfDelivery = 'Mode of Delivery',
      language = 'Language', level = 'Level', category = 'Category';
  List<String> gradeList = ['Class', 'Grade 1'],
      subjectList = ['Subject'],
      courseList = ['Course Name'],
      modeOfDeliveryTypes = ['Mode of Delivery', "Online", "Offline"],
      languageList = ['Language'], levelList = ['Level', "Easy", "Medium", "Hard"], categoryList = ['Category'];

  @override
  void initState() {
    super.initState();
    getGrades(context, Constants.currentBranchId).then((value) {
      debugPrint('value: $value // ${Constants.currentBranchId}');
    });
    getSubjects();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Add Course'),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle, color: appColorYellow,),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey)
                                  ),
                                ),
                              ),
                              const Icon(Icons.radio_button_checked, color: Colors.grey,),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey)
                                  ),
                                ),
                              ),
                              const Icon(Icons.radio_button_checked, color: Colors.grey,),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey)
                                  ),
                                ),
                              ),
                              const Icon(Icons.radio_button_checked, color: Colors.grey,)
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Text('Step 1', style: setTextStyle(14, FontWeight.w400),),
                            const Expanded(child: SizedBox()),
                            Text('Step 2', style: setTextStyle(14, FontWeight.w400),),
                            const Expanded(child: SizedBox()),
                            Text('Step 3', style: setTextStyle(14, FontWeight.w400),),
                            const Expanded(child: SizedBox()),
                            Text('Step 4', style: setTextStyle(14, FontWeight.w400),),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedGrade,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: gradeList.map((subject) {
                      return DropdownMenuItem(
                          value: subject,
                          child: Text(
                            subject,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedGrade = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedSubject,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: subjectList.map((subject) {
                      return DropdownMenuItem(
                          value: subject,
                          child: Text(
                            subject,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (changedSubject) {
                      setState(() {
                        selectedSubject = changedSubject as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  TextFormField(
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: 'Course Name',
                        hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                    ),
                    style: setTextStyle(16.0, FontWeight.w400),
                    onTap: () {},
                    validator: (val) {
                      return null;
                    },
                  ),
                  // DropdownButton2(
                  //   isExpanded: true,
                  //   underline: Container(),
                  //   value: courseName,
                  //   buttonStyleData: ButtonStyleData(
                  //       decoration: BoxDecoration(
                  //         border: Border.all(
                  //             color: const Color.fromRGBO(26, 35, 47, 0.1),
                  //             width: 1),
                  //         borderRadius: BorderRadius.circular(50),
                  //       ),
                  //       padding: const EdgeInsets.only(right: 10)
                  //   ),
                  //   iconStyleData: const IconStyleData(
                  //       icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  //   hint: Text(
                  //     '-- select --',
                  //     style: setTextStyle(
                  //         12.0, FontWeight.w700, Colors.grey),
                  //   ),
                  //   items: courseList.map((course) {
                  //     return DropdownMenuItem(
                  //         value: course,
                  //         child: Text(
                  //           course,
                  //           style: setTextStyle(16.0, FontWeight.w400),
                  //         ));
                  //   }).toList(),
                  //   onChanged: (val) {
                  //     setState(() {
                  //       courseName = val as String;
                  //     });
                  //   },
                  // ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: modeOfDelivery,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: modeOfDeliveryTypes.map((modeOfDelivery) {
                      return DropdownMenuItem(
                          value: modeOfDelivery,
                          child: Text(
                            modeOfDelivery,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        modeOfDelivery = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  TextFormField(
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: 'Language',
                        hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                    ),
                    style: setTextStyle(16.0, FontWeight.w400),
                    onTap: () {},
                    validator: (val) {
                      return null;
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: level,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: levelList.map((level) {
                      return DropdownMenuItem(
                          value: level,
                          child: Text(
                            level,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        level = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: category,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: categoryList.map((value) {
                      return DropdownMenuItem(
                          value: value,
                          child: Text(
                            value,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        category = val as String;
                      });
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton((){
                      nextScreenPushWithoutAnimation(context, const AddDuration());
                    }, 'Next'),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}