import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/createCourseModels/created_course_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_duration.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class AddCourse extends StatefulWidget {
  final List<CourseCategoryModel> categories;
  CreatedCourseModel? createdCourse;
  final bool isEdit;
  AddCourse({required this.categories, this.isEdit = false ,super.key, this.createdCourse});

  @override
  State<AddCourse> createState() => _AddCourseState();
}

class _AddCourseState extends State<AddCourse> {
  CreatedCourseModel? createdCourse;
  TextEditingController courseNameController = TextEditingController();
  TextEditingController languageController = TextEditingController();
  String? selectedModeOfDelivery, selectedLevel;
  List selectedGrade = [], selectedSubject = [], selectedCategory = [];
  List gradeList = [], subjectList = [], categoryList = [],
      modesOfDelivery = ["Online", "Offline"],
      levelList = ["Easy", "Medium", "Hard"];
  bool showError = false;

  @override
  void initState() {
    super.initState();
    createdCourse = widget.createdCourse;
    for(var category in widget.categories) {
      categoryList.add([category.name, category.id]);
    }
    getGrades(context).then((value) {
      List classIds = [];
      for(GradeModel grade in value) {
        if(!classIds.contains(grade.gradeId)){
          classIds.add(grade.gradeId);
          gradeList.add([grade.gradeName, grade.gradeId]);
        }
      }
      if(widget.isEdit) {
        initializeFields();
      }
      setState(() {});
    });
    getSubjects().then((value) {
      for(var subject in value) {
        subjectList.add([subject.name, subject.id]);
      }
      setState(() {
        if(widget.isEdit) {
          initializeFields();
        }
      });
    });
  }

  initializeFields() {
    for(var grade in gradeList) {
      if(grade[1] == createdCourse?.gradeId?.id) {
        selectedGrade = grade;
        setState(() {});
        break;
      }
    }
    for(var subject in subjectList) {
      if(subject[1] == createdCourse?.subjectId?.id) {
        selectedSubject = subject;
        break;
      }
    }
    courseNameController = TextEditingController(text: createdCourse?.name);
    selectedModeOfDelivery = createdCourse?.modeOfDelivery;
    languageController = TextEditingController(text: createdCourse?.language);
    selectedLevel = createdCourse?.level;
    for(var category in categoryList) {
      if(category[1] == createdCourse?.courseCategoryId?.id){
        selectedCategory = category;
        break;
      }
    }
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
                // crossAxisAlignment: CrossAxisAlignment.start,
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
                    value: selectedGrade.isNotEmpty? selectedGrade: null,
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
                      'Class',
                      style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                    ),
                    items: gradeList.map((grade) {
                      return DropdownMenuItem(
                          value: grade,
                          child: Text(
                            grade[0],
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedGrade = val as List;
                        debugPrint('changes: $selectedGrade');
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedSubject.isNotEmpty? selectedSubject: null,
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
                      'Subject',
                      style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                    ),
                    items: subjectList.map((subject) {
                      return DropdownMenuItem(
                          value: subject,
                          child: Text(
                            subject[0],
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (changedSubject) {
                      setState(() {
                        selectedSubject = (changedSubject as List);
                        debugPrint('changes: $selectedSubject');
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  TextFormField(
                    controller: courseNameController,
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
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedModeOfDelivery,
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
                      'Mode of Delivery',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey),
                    ),
                    items: modesOfDelivery.map((modeOfDelivery) {
                      return DropdownMenuItem(
                          value: modeOfDelivery,
                          child: Text(
                            modeOfDelivery,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedModeOfDelivery = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  TextFormField(
                    controller: languageController,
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
                    value: selectedLevel,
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
                      'Level',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey),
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
                        selectedLevel = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedCategory.isNotEmpty? selectedCategory: null,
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
                      'Selected Category',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey),
                    ),
                    items: categoryList.map((value) {
                      return DropdownMenuItem(
                          value: value,
                          child: Text(
                            value[0],
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedCategory = val as List;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  Visibility(
                      visible: showError,
                      child: Text('One or more fields are missing!', style: setTextStyle(12, FontWeight.normal, const Color.fromRGBO(240, 41, 41, 1)),)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton((){
                      if(
                      selectedGrade.isEmpty || selectedSubject.isEmpty || courseNameController.text.isEmpty ||
                      selectedModeOfDelivery == null || languageController.text.isEmpty || selectedLevel == null ||
                      selectedCategory.isEmpty
                      ) {
                        showError = true;
                        setState(() {});
                      } else {
                        showError = false;
                        setState(() {});
                        Map courseDetails = {
                          'classId': selectedGrade[1],
                          'subjectId': selectedSubject[1],
                          'courseName': courseNameController.text,
                          'modeOfDelivery': selectedModeOfDelivery,
                          'language': languageController.text,
                          'level': selectedLevel,
                          'categoryId': selectedCategory[1],
                        };
                        nextScreenPushWithoutAnimation(
                            context,
                            AddDuration(
                              courseDetails: courseDetails,
                              isEdit: widget.isEdit,
                              createdCourse: createdCourse,
                            ));
                      }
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