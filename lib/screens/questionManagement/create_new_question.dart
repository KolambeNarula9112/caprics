import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/models/questionManagementModels/topics_and_concepts_model.dart';
import 'package:caprics/screens/questionManagement/question.dart';
import 'package:caprics/services/lookUp/look_ups.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/get_categories.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_boards.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/services/questionManagement/get_topics_and_concepts.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/drop_down_button_style.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class CreateNewQuestion extends StatefulWidget {
  const CreateNewQuestion({super.key});

  @override
  State<CreateNewQuestion> createState() => _CreateNewQuestionState();
}

class _CreateNewQuestionState extends State<CreateNewQuestion> {
  List selectedBoard = [],
      selectedSubject = [],
      selectedGrade = [],
      selectedTaxanomy = [],
      selectedDifficultyLevel = [],
      selectedQuestionForm = [],
      selectedQuestionScore = [],
      selectedQuestionFormat = [],
      boardList = [],
      gradeList = [],
      subjectList = [],
      taxanomyList = [],
      difficultyLevelList = [],
      questionFormList = [],
      questionScoreList = [];
  List<TopicModel> topicList = [], totalTopicList = [];
  List<ConceptModel> conceptList = [];
  List<CourseModel> courses = [];

  CourseModel? selectedCourse;
  TopicModel? selectedTopic;
  ConceptModel? selectedConcept;
  bool isError = false;

  List<List<String>> questionFormat = [
    ['Single Choice', 'Single Select'],
    ['Multiple Choice', 'Multi Select'],
    ['One Word', 'One Word'],
    ['Subjective', 'Subjective'],
    ['Match the Following', 'Match'],
    ['Fill in the Blank', 'Fill'],
    ['Sort', 'Sort'],
    ['Drag & Drop', 'Drag'],
    ['Hotspot', 'Hotspot']
  ];

  @override
  void initState() {
    super.initState();
    getBoards().then((value) {
      boardList = value;
      if (mounted) {
        setState(() {});
      }
    });
    getGrades().then((value) {
      List classIds = [];
      for (GradeModel grade in value) {
        if (!classIds.contains(grade.gradeId)) {
          classIds.add(grade.gradeId);
          gradeList.add([grade.gradeName, grade.gradeId]);
        }
      }
      debugPrint('!@# grades list $gradeList');
      if (mounted) {
        setState(() {});
      }
    });
    getMasterSubjects().then((value) {
      for (var subject in value) {
        subjectList.add([subject.name, subject.id]);
      }
      if (mounted) {
        setState(() {});
      }
    });
    getTaxanomies().then((taxanomies) {
      for (TaxanomyModel tax in taxanomies) {
        taxanomyList.add([tax.name, tax.id]);
      }
      if (mounted) {
        setState(() {});
      }
    });
    getCategories().then((value) {
      for (var assignedCourse in value) {
        if (assignedCourse.bundle != null) {
          for (var course in assignedCourse.bundle!.courses) {
            if (!courses.contains(course)) {
              courses.add(course);
            }
          }
        }
      }
      if (mounted) {
        setState(() {});
      }
    });
    getTopicsAndConcepts().then((value) {
      totalTopicList = value;
      if (mounted) {
        setState(() {});
      }
    });
    getDifficultyLevel().then((value) {
      difficultyLevelList = value;
      if (mounted) {
        setState(() {});
      }
    });
    getQuestionForm().then((value) {
      questionFormList = value;
      if (mounted) {
        setState(() {});
      }
    });
    getQuestionScore().then((value) {
      questionScoreList = value;
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Manage Question'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          children: [
                            Icon(Icons.check_circle, color: appColorYellow),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey)),
                              ),
                            ),
                            const Icon(
                              Icons.radio_button_checked,
                              color: Colors.grey,
                            ),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey)),
                              ),
                            ),
                            const Icon(
                              Icons.radio_button_checked,
                              color: Colors.grey,
                            ),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey)),
                              ),
                            ),
                            const Icon(
                              Icons.radio_button_checked,
                              color: Colors.grey,
                            )
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            'Step 1',
                            style: setTextStyle(14, FontWeight.w400),
                          ),
                          const Expanded(child: SizedBox()),
                          Text(
                            'Step 2',
                            style: setTextStyle(14, FontWeight.w400),
                          ),
                          const Expanded(child: SizedBox()),
                          Text(
                            'Step 3',
                            style: setTextStyle(14, FontWeight.w400),
                          ),
                          const Expanded(child: SizedBox()),
                          Text(
                            'Step 4',
                            style: setTextStyle(14, FontWeight.w400),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedBoard.isNotEmpty ? selectedBoard : null,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: boardList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e[0],
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedBoard = val as List;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Board', required: true)
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value:
                          selectedSubject.isNotEmpty ? selectedSubject : null,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: subjectList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e[0],
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedSubject = val as List;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Subject', required: true)
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedGrade.isNotEmpty ? selectedGrade : null,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: gradeList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e[0],
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedGrade = val as List;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Class', required: true)
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedCourse,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: courses
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e.name,
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedCourse = val;
                          topicList = [];
                          conceptList = [];
                          selectedConcept = null;
                          selectedTopic = null;
                          for (int i = 0; i < totalTopicList.length; i++) {
                            if (totalTopicList[i].courseId ==
                                selectedCourse?.id) {
                              topicList.add(totalTopicList[i]);
                            }
                          }
                        });
                      },
                    ),
                    textFieldTitle(title: 'Course')
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedTopic,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: topicList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e.topicName ?? '',
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedTopic = val!;
                          conceptList = val.concepts;
                          selectedConcept = null;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Topic')
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedConcept,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: conceptList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e.conceptName ?? '',
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedConcept = val!;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Concept')
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value:
                          selectedTaxanomy.isNotEmpty ? selectedTaxanomy : null,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: taxanomyList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e[0],
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedTaxanomy = val as List;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Taxanomy')
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedDifficultyLevel.isNotEmpty
                          ? selectedDifficultyLevel
                          : null,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: difficultyLevelList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e[0],
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedDifficultyLevel = val! as List;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Difficulty Level')
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedQuestionForm.isNotEmpty
                          ? selectedQuestionForm
                          : null,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: questionFormList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e[0],
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedQuestionForm = val! as List;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Question Form')
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedQuestionScore.isNotEmpty
                          ? selectedQuestionScore
                          : null,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: questionScoreList
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e[0],
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedQuestionScore = val! as List;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Question Score')
                  ],
                ),
                const SizedBox(height: 15),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    DropdownButton2(
                      isExpanded: true,
                      underline: Container(),
                      value: selectedQuestionFormat.isNotEmpty
                          ? selectedQuestionFormat
                          : null,
                      buttonStyleData: buttonStyleData,
                      iconStyleData: const IconStyleData(
                          icon: Icon(Icons.keyboard_arrow_down_rounded)),
                      dropdownStyleData:
                          const DropdownStyleData(maxHeight: 150),
                      hint: Text(
                        '',
                        style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                      ),
                      items: questionFormat
                          .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e[0],
                                style: setTextStyle(16.0, FontWeight.w400),
                              )))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedQuestionFormat = val!;
                        });
                      },
                    ),
                    textFieldTitle(title: 'Question Format', required: true)
                  ],
                ),
                Visibility(
                  visible: isError,
                  child: Column(
                    children: [
                      const SizedBox(height: 15),
                      Text(
                        'One of the required fields is missing',
                        style: setTextStyle(14, FontWeight.w500, Colors.red),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: yellowRoundedButton(() {
                    isError = false;
                    setState(() {});
                    validateFields();
                  }, 'Next'),
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  validateFields() {
    if (selectedBoard.isEmpty ||
        selectedSubject.isEmpty ||
        selectedGrade.isEmpty ||
        selectedQuestionFormat.isEmpty) {
      isError = true;
      setState(() {});
    } else {
      Map<String, dynamic> formBody = {
        'board': selectedBoard[1],
        'subject': selectedSubject[1],
        'class': selectedGrade[1],
        'questionType': selectedQuestionFormat[1]
      };
      if (selectedCourse != null) {
        formBody.addAll({'course': selectedCourse?.id});
      }
      if (selectedTopic != null) {
        formBody.addAll({'topic': selectedTopic?.id});
      }
      if (selectedConcept != null) {
        formBody.addAll({'concept': selectedConcept?.id});
      }
      if (selectedTaxanomy.isNotEmpty) {
        formBody.addAll({'taxonomy': selectedTaxanomy[1]});
      }
      if (selectedDifficultyLevel.isNotEmpty) {
        formBody.addAll({'difficultyLevel': selectedDifficultyLevel[1]});
      }
      if (selectedQuestionForm.isNotEmpty) {
        formBody.addAll({'questionForm': selectedQuestionForm[1]});
      }
      if (selectedQuestionScore.isNotEmpty) {
        formBody.addAll({'questionScore': selectedQuestionScore[1]});
      }
      nextScreenPushWithoutAnimation(context, Question(formData: formBody));
    }
  }
}
