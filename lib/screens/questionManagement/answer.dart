import 'dart:io';

import 'package:ann_quill_html_editor/ann_quill_html_editor.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/questionManagement/explanation.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class Answer extends StatefulWidget {
  const Answer({super.key});

  @override
  State<Answer> createState() => _AnswerState();
}

class _AnswerState extends State<Answer> {


  final QuillEditorController quillController = QuillEditorController();
  List answers = [];
  int selectedValue = 65;

  @override
  void initState() {
    super.initState();
    File? image;
    answers.add([QuillEditorController(), false, image, 65]);
  }

  Future pickImage(index) async {
    try {
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if(image == null) return;
      final imageTemp = File(image.path);
      setState(() {
        answers[index][2] = imageTemp;
      });
    } on PlatformException catch(e) {
      debugPrint('Failed to pick image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Answer', addButton: true, addButtonFunction: addFunction),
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
                                      border: Border.all(color: appColorYellow)
                                  ),
                                ),
                              ),
                              Icon(Icons.check_circle, color: appColorYellow),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: appColorYellow)
                                  ),
                                ),
                              ),
                              Icon(Icons.check_circle, color: appColorYellow),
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
                  Column(
                    children: answers.map((e) => Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${String.fromCharCode(e[3])}.', style: setTextStyle(15, FontWeight.w500)),
                            GestureDetector(
                              onTap: () {
                                e[1] = !e[1];
                                setState(() {});
                              },
                              child: Text(
                                'Switch to ${e[1]? 'basic': 'advance'} editor',
                                style: setTextStyle(12, FontWeight.w500).copyWith(
                                    decoration: TextDecoration.underline
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 15),
                        e[1]?
                        Container(
                          height: 300,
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
                                      setState(() {
                                        // _hasFocus = focus;
                                      });
                                    },
                                    onTextChanged: (text) {
                                      quillController.getText().then((value) {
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
                          decoration: textInputDecoration.copyWith(
                              hintText: 'Write your answer...',
                              hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey)
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () async {
                                await pickImage(answers.indexOf(e));
                              },
                              child: Row(
                                children: [
                                  Image.asset('assets/icons/upload_image.png', scale: 3.0),
                                  const SizedBox(width: 8),
                                  Text('Upload image', style: setTextStyle(14, FontWeight.w500))
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Radio(
                                    value: e[3],
                                    groupValue: selectedValue,
                                    visualDensity: const VisualDensity(horizontal: -4),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedValue = value!;
                                      });
                                    }
                                ),
                                Text('is Correct', style: setTextStyle(12, FontWeight.w500))
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 5),
                        if(e[2] != null)
                          SizedBox(
                            height: 100,
                            child: Image.file(e[2], fit: BoxFit.cover),
                          ),
                        const SizedBox(height: 15)
                      ],
                    )).toList(),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: yellowRoundedButton(() {
                      nextScreenPushWithoutAnimation(context, const Explanation());
                    }, 'Next'),
                  ),
                  const SizedBox(height: 15,),
                ],
              ),
            ),
          )
      ),
    );
  }

  addFunction() {
    debugPrint('here');
    File? image;
    answers.add([QuillEditorController(), false, image, 65+ answers.length]);
    setState(() {

    });
  }
}
