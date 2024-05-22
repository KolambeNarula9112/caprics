import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/drop_down_button_style.dart';
import 'package:caprics/widgets/multiform_step3_widget.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class FillInTheBlanks extends StatefulWidget {
  final String question;
  const FillInTheBlanks({required this.question, super.key});

  @override
  State<FillInTheBlanks> createState() => _FillInTheBlanksState();
}

class _FillInTheBlanksState extends State<FillInTheBlanks> {
  List<String> questionParts = [];
  String? selectedQuestionPart;

  @override
  void initState() {
    super.initState();
    String tempString = '';
    for(int i=0; i<widget.question.length; i++) {
      if(widget.question[i] != " ") {
        tempString += widget.question[i];
      }
      else if(widget.question[i] == " " && tempString.isNotEmpty) {
        questionParts.add(tempString);
        if(questionParts.length == 1){
          questionParts.add(questionParts[0]);
        }
        tempString = '';
      }
    }
    if(mounted) {
      setState(() {});
    }
    debugPrint('!@#!@#!@# $questionParts');

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Answer'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const MultiformStep3Widget(),
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedQuestionPart ,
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
                  items: [
                    for(int i=0; i<questionParts.length; i++)
                      DropdownMenuItem(
                          value: i,
                          child: Text(
                            i==0? 'Before ${questionParts[i]}': 'After ${questionParts[i]}',
                            style: setTextStyle(16.0, FontWeight.w400),
                          )
                      )
                  ],
                  onChanged: (val) {
                    setState(() {
                      selectedQuestionPart = val! as String;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
