import 'dart:io';

import 'package:ann_quill_html_editor/ann_quill_html_editor.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/questionManagement/explanation.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/drop_down_button_style.dart';
import 'package:caprics/widgets/multiform_step3_widget.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class FillInTheBlanks extends StatefulWidget {
  final String question;
  final Map<String, dynamic> formData;
  const FillInTheBlanks({required this.question, required this.formData, super.key});

  @override
  State<FillInTheBlanks> createState() => _FillInTheBlanksState();
}

class _FillInTheBlanksState extends State<FillInTheBlanks> {
  List<String> questionParts = [];
  List blanks = [];

  @override
  void initState() {
    super.initState();
    File? image;
    String? selectedQuestionPart;
    debugPrint('!@#!@#!@# ${widget.question}');
    blanks.add([QuillEditorController(), TextEditingController(), false, image, selectedQuestionPart]);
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

  Future pickImage(index) async {
    try {
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if(image == null) return;
      final imageTemp = File(image.path);
      setState(() {
        blanks[index][3] = imageTemp;
      });
    } on PlatformException catch(e) {
      debugPrint('Failed to pick image: $e');
    }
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
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const MultiformStep3Widget(),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      File? image;
                      String? selectedQuestionPart;
                      blanks.add([QuillEditorController(), TextEditingController(), false, image, selectedQuestionPart]);
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: appColorYellow
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    child: Text(
                      'Add option',
                      style: setTextStyle(13, FontWeight.w500),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Column(
                  children: blanks.map((e) {
                    int i = blanks.indexOf(e);
                    return Column(
                      children: [
                        DropdownButton2(
                          isExpanded: true,
                          underline: Container(),
                          value: e[4],
                          buttonStyleData: buttonStyleData,
                          iconStyleData: const IconStyleData(
                              icon: Icon(Icons.keyboard_arrow_down_rounded)
                          ),
                          hint: Text(
                            'Select blank position',
                            style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                          ),
                          dropdownStyleData: const DropdownStyleData(
                              maxHeight: 150
                          ),
                          items: [
                            for(int j=0; j<questionParts.length; j++)
                              DropdownMenuItem(
                                  value: j.toString(),
                                  child: Text(
                                    j==0? 'Before ${questionParts[j]}': 'After ${questionParts[j]}',
                                    style: setTextStyle(16.0, FontWeight.w400),
                                  )
                              )
                          ],
                          onChanged: (val) {
                            setState(() {
                              e[4] = val!;
                            });
                          },
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${String.fromCharCode(65 + i)}.',
                                style: setTextStyle(15, FontWeight.w500)),
                            GestureDetector(
                              onTap: () {
                                e[2] = !e[2];
                                setState(() {});
                              },
                              child: Text(
                                'Switch to ${e[2]? 'basic': 'advance'} editor',
                                style: setTextStyle(12, FontWeight.w500).copyWith(
                                    decoration: TextDecoration.underline
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 15),
                        e[2]?
                        Container(
                          height: 200,
                          decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(10)),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Column(
                              children: [
                                ToolBar.scroll(
                                  toolBarColor: Colors.grey.withOpacity(0.3),
                                  padding: const EdgeInsets.all(8),
                                  iconSize: 25,
                                  iconColor: Colors.black,
                                  activeIconColor: Colors.greenAccent.shade400,
                                  controller: e[0],
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  direction: Axis.horizontal,
                                ),
                                Expanded(
                                  child: QuillHtmlEditor(
                                    controller: e[0],
                                    isEnabled: true,
                                    minHeight: 150,
                                    textStyle: setTextStyle(15, FontWeight.w500),
                                    hintText: '',
                                    hintTextStyle: setTextStyle(15, FontWeight.w500),
                                    hintTextAlign: TextAlign.start,
                                    padding: const EdgeInsets.only(left: 10, top: 10),
                                    hintTextPadding: const EdgeInsets.only(left: 20),
                                    backgroundColor: Colors.white,
                                    onFocusChanged: (focus) {
                                      debugPrint('has focus $focus');
                                    },
                                    onTextChanged: (text) {
                                      e[0].getText().then((value) {
                                        debugPrint('widget text change $value');
                                      });
                                    },
                                    onEditorCreated: () {
                                      debugPrint('Editor has been loaded');
                                      // setHtmlText('Testing text on load');
                                    },
                                    onEditorResized: (height) =>
                                        debugPrint('Editor resized $height'),
                                    onSelectionChanged: (sel) =>
                                        debugPrint('index ${sel.index}, range ${sel.length}'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ):
                        TextFormField(
                          controller: e[1],
                          decoration: textInputDecoration.copyWith(
                              hintText: 'Write your answer...',
                              hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey)
                          ),
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () async {
                            await pickImage(i);
                          },
                          child: Row(
                            children: [
                              Image.asset('assets/icons/upload_image.png', scale: 3.0),
                              const SizedBox(width: 8),
                              Text('Upload image', style: setTextStyle(14, FontWeight.w500))
                            ],
                          ),
                        ),
                        e[3] != null ? const SizedBox(height: 5): const SizedBox(height: 25),
                        if(e[3] != null)
                          SizedBox(
                            height: 100,
                            child: Image.file(e[3], fit: BoxFit.cover),
                          ),
                        const SizedBox(height: 25),
                      ],
                    );
                  }).toList(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: yellowRoundedButton(() {
                    debugPrint('###@@@ $blanks');
                    addResponses();
                    // nextScreenPushWithoutAnimation(context, const Explanation(formData: {}));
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

  addResponses() async {
    List responses = [], answerImages = [];
    for(var blank in blanks) {
      Map<String, dynamic> response = {};
      response.addAll({'responseText': blank[4]});
      if(blank[2]) {
        await blank[0].getText().then((val) {
          if(val.isNotEmpty) {
            response.addAll({'answerText': val});
          }
        });
      } else {
        if(blank[1].text.isNotEmpty) {
          response.addAll({'answerText': blank[1].text});
        }
      }
      if(blank[3] != null) {
        response.addAll({'isAnswerImage': true});
        answerImages.add(blank[3]);
      }
      responses.add(response);
    }
    if(answerImages.isNotEmpty) {
      widget.formData.addAll({'answerImages': answerImages});
    }
    if(responses.isNotEmpty) {
      widget.formData.addAll({'responses': responses});
    }
    nextScreenPushWithoutAnimation(context, Explanation(formData: widget.formData));
  }
}
