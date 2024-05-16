import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/questionManagement/question.dart';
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

  String? selectedBoard, selectedSubject, selectedClass, selectedTopic, selectedConcept, selectedTaxanomy,
  selectedDifficultyLevel, selectedQuestionForm, selectedQuestionScore, selectedQuestionFormat;

  List<String> dropdownDummy = ['data0', 'data1', 'data2', 'data3'];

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
                const SizedBox(height: 15,),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedBoard ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Board',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Board $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedBoard = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedSubject ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Subject',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Subject $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedSubject = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedClass ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Class',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Class $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedClass = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedTopic ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Topic',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Topic $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedTopic = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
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
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Concept $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedConcept = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedTaxanomy ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Taxanomy',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Taxanomy $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedTaxanomy = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedDifficultyLevel ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Difficulty Level',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Difficulty Level $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedDifficultyLevel = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedQuestionForm ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Question Form',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Question Form $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedQuestionForm = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedQuestionScore ,
                  buttonStyleData: buttonStyleData,
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Question Score',
                    style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                  ),
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Question Score $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedQuestionScore = val!;
                    });
                  },
                ),
                const SizedBox(height: 15,),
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
                  items: dropdownDummy.map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        'Question Format $e',
                        style: setTextStyle(16.0, FontWeight.w400),
                      ))
                  ).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedQuestionFormat = val!;
                    });
                  },
                ),
                const SizedBox(height: 25,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: yellowRoundedButton(() {
                    nextScreenPushWithoutAnimation(context, const Question());
                  }, 'Next'),
                ),
                const SizedBox(height: 15,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
