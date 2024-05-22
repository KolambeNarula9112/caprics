import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/models/questionManagementModels/topics_and_concepts_model.dart';
import 'package:caprics/screens/questionManagement/question.dart';
import 'package:caprics/services/lookUp/look_ups.dart';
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

  List selectedBoard = [], selectedSubject =[], selectedGrade = [], selectedTaxanomy = [],
      selectedDifficultyLevel = [], selectedQuestionForm = [], selectedQuestionScore = [],
      boardList = [], gradeList = [], subjectList = [], taxanomyList = [], difficultyLevelList = [],
      questionFormList = [], questionScoreList = [];
  List<TopicModel> topicList = [];
  List<ConceptModel> conceptList = [];

  TopicModel? selectedTopic;
  ConceptModel? selectedConcept;

  String? selectedQuestionFormat;

  List<String> questionFormat = ['Single Choice', 'Multiple Choice', 'One Word',
    'Subjective', 'Match the Following', 'Fill in the Blank', 'Sort', 'Drag & Drop', 'Hotspot'];

  @override
  void initState() {
    super.initState();
    getBoards().then((value) {
      boardList =value;
      if(mounted) {
        setState(() {});
      }
    });
    getGrades().then((value) {
      List classIds = [];
      for(GradeModel grade in value) {
        if(!classIds.contains(grade.gradeId)){
          classIds.add(grade.gradeId);
          gradeList.add([grade.gradeName, grade.gradeId]);
        }
      }
      if(mounted) {
        setState(() {});
      }
    });
    getMasterSubjects().then((value) {
      for(var subject in value) {
        subjectList.add([subject.name, subject.id]);
      }
      if(mounted) {
        setState(() {});
      }
    });
    getTaxanomies().then((taxanomies) {
      for(TaxanomyModel tax in taxanomies) {
        taxanomyList.add([tax.name, tax.id]);
      }
      if(mounted) {
        setState(() {});
      }
    });
    getTopicsAndConcepts().then((value) {
      topicList = value;
      if(mounted) {
        setState(() {});
      }
    });
    getDifficultyLevel().then((value) {
      difficultyLevelList = value;
      if(mounted) {
        setState(() {});
      }
    });
    getQuestionForm().then((value) {
      questionFormList = value;
      if(mounted) {
        setState(() {});
      }
    });
    getQuestionScore().then((value) {
      questionScoreList = value;
      if(mounted) {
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
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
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
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedBoard.isNotEmpty? selectedBoard: null,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Board',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: boardList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e[0],
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedBoard = val as List;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedSubject.isNotEmpty? selectedSubject: null,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Subject',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: subjectList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e[0],
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedSubject = val as List;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedGrade.isNotEmpty? selectedGrade: null,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Class',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: gradeList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e[0],
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedGrade = val as List;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedTopic,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Topic',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: topicList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e.topicName ?? '',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedTopic = val!;
                      conceptList = val.concepts ;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedConcept ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Concept',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: conceptList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e.conceptName ?? '',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedConcept = val!;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedTaxanomy.isNotEmpty? selectedTaxanomy: null,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Taxanomy',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: taxanomyList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e[0],
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedTaxanomy = val as List;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedDifficultyLevel.isNotEmpty? selectedDifficultyLevel: null,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Difficulty Level',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: difficultyLevelList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e[0],
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedDifficultyLevel = val! as List;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedQuestionForm.isNotEmpty? selectedQuestionForm: null,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Question Form',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: questionFormList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e[0],
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedQuestionForm = val! as List;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedQuestionScore.isNotEmpty? selectedQuestionScore: null,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Question Score',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: questionScoreList.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e[0],
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedQuestionScore = val! as List;
                    });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedQuestionFormat ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Question Format',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                  ),
                  items: questionFormat.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e,
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedQuestionFormat = val!;
                    });
                  },
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: yellowRoundedButton(() {
                    nextScreenPushWithoutAnimation(context, Question(questionFormat: selectedQuestionFormat!));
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
}
