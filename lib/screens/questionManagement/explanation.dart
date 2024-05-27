import 'dart:io';

import 'package:ann_quill_html_editor/ann_quill_html_editor.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/services/questionManagement/create_question.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class Explanation extends StatefulWidget {
  final Map<String, dynamic> formData;
  const Explanation({required this.formData, super.key});

  @override
  State<Explanation> createState() => _ExplanationState();
}

class _ExplanationState extends State<Explanation> {

  final QuillEditorController explanationQuillController = QuillEditorController();
  final QuillEditorController hintQuillController = QuillEditorController();
  File? explanationImage;

  @override
  void initState() {
    super.initState();
    debugPrint('!@# body ${widget.formData}');
  }

  Future pickImage() async {
    try {
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if(image == null) return;
      final imageTemp = File(image.path);
      setState(() {
        explanationImage = imageTemp;
      });
    } on PlatformException catch(e) {
      debugPrint('Failed to pick image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Explanation'),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                                      border: Border.all(color: appColorYellow)
                                  ),
                                ),
                              ),
                              Icon(Icons.check_circle, color: appColorYellow)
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
                            controller: explanationQuillController,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            direction: Axis.horizontal,
                          ),
                          Expanded(
                            child: QuillHtmlEditor(
                              controller: explanationQuillController,
                              isEnabled: true,
                              minHeight: 200,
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
                                explanationQuillController.getText().then((value) {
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
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () async {
                      await pickImage();
                    },
                    child: Row(
                      children: [
                        Image.asset('assets/icons/upload_image.png', scale: 3.0),
                        const SizedBox(width: 8),
                        Text('Upload image', style: setTextStyle(14, FontWeight.w500))
                      ],
                    ),
                  ),
                  if(explanationImage != null)
                    const SizedBox(height: 15),
                  if(explanationImage != null)
                    SizedBox(
                      height: 100,
                      child: Image.file(explanationImage!, fit: BoxFit.cover),
                    ),
                  const SizedBox(height: 20),
                  Text(
                    'Hint',
                    style: setTextStyle(16, FontWeight.w600),
                  ),
                  const SizedBox(height: 15,),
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
                            controller: hintQuillController,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            direction: Axis.horizontal,
                          ),
                          Expanded(
                            child: QuillHtmlEditor(
                              controller: hintQuillController,
                              isEnabled: true,
                              minHeight: 200,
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
                                explanationQuillController.getText().then((value) {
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
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: yellowRoundedButton(() async {
                      await explanationQuillController.getText().then((value) {
                        if(value.isNotEmpty) {
                          widget.formData.addAll({'explanationText': value});
                        }
                      });
                      await hintQuillController.getText().then((value) {
                        if(value.isNotEmpty) {
                          widget.formData.addAll({'hintText': value});
                        }
                      });
                      if(explanationImage != null) {
                        widget.formData.addAll({'explanationImage': explanationImage});
                      }
                      debugPrint('!@# body ${widget.formData}');
                      createQuestion(widget.formData);
                    }, 'Save'),
                  ),
                  const SizedBox(height: 15,),
                ],
              ),
            ),
          )
      ),
    );
  }
}
