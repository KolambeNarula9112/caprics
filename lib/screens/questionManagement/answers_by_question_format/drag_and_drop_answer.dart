import 'package:ann_quill_html_editor/ann_quill_html_editor.dart';
import 'package:caprics/screens/questionManagement/explanation.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/multiform_step3_widget.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class DragAndDrop extends StatefulWidget {
  final List tapPoints;
  final Map<String, dynamic> formData;
  const DragAndDrop({required this.formData, required this.tapPoints, super.key});

  @override
  State<DragAndDrop> createState() => _DragAndDropState();
}

class _DragAndDropState extends State<DragAndDrop> {

  List pointAnswers = [];

  @override
  void initState() {
    super.initState();
    for(int i=0; i< widget.tapPoints.length; i++){
      pointAnswers.add([TextEditingController(), QuillEditorController(), false]);
    }
    debugPrint('!@# in drag ${widget.tapPoints}');
    setState(() {});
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
                  Column(
                    children: pointAnswers.map((e) {
                      int i = pointAnswers.indexOf(e);
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('P${i+1}.',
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
                                    controller: e[1],
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    direction: Axis.horizontal,
                                  ),
                                  Expanded(
                                    child: QuillHtmlEditor(
                                      controller: e[1],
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
                                        e[1].getText().then((value) {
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
                            controller: e[0],
                            decoration: textInputDecoration.copyWith(
                                hintText: 'Write your answer...',
                                hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey)
                            ),
                          ),
                          const SizedBox(height: 15)
                        ],
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: yellowRoundedButton(() {
                      addResponses();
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

  addResponses() async {
    List points = [];
    for(int i=0; i<pointAnswers.length; i++) {
      Map<String, dynamic> map = {};
      if(pointAnswers[i][2]) {
        await pointAnswers[i][1].getText().then((val) {
          if(val.isNotEmpty) {
            map.addAll({'answerText': val});
          }
        });
      } else {
        if(pointAnswers[i][0].text.isNotEmpty) {
          map.addAll({'answerText': pointAnswers[i][0].text});
        }
      }
      map.addAll({'x': widget.tapPoints[i][0]});
      map.addAll({'y': widget.tapPoints[i][1]});
      points.add(map);
    }
    if(points.isNotEmpty) {
      widget.formData.addAll({'extraDetails': {'points': points}});
    }
    nextScreenPushWithoutAnimation(context, Explanation(formData: widget.formData));
  }
}
