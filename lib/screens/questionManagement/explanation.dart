import 'package:ann_quill_html_editor/ann_quill_html_editor.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class Explanation extends StatefulWidget {
  const Explanation({super.key});

  @override
  State<Explanation> createState() => _ExplanationState();
}

class _ExplanationState extends State<Explanation> {

  final QuillEditorController explanationQuillController = QuillEditorController();
  final QuillEditorController hintQuillController = QuillEditorController();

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
                  const SizedBox(height: 15,),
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
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: yellowRoundedButton(() {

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
