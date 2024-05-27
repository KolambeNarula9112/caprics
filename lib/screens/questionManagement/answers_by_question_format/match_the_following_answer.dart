import 'dart:io';

import 'package:ann_quill_html_editor/ann_quill_html_editor.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/questionManagement/explanation.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/multiform_step3_widget.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class MatchTheFollowing extends StatefulWidget {
  final Map<String, dynamic> formData;
  const MatchTheFollowing({required this.formData, super.key});

  @override
  State<MatchTheFollowing> createState() => _MatchTheFollowingState();
}

class _MatchTheFollowingState extends State<MatchTheFollowing> {

  List<MatchingItemModel> matching = [];

  @override
  void initState() {
    super.initState();
    MatchingItemModel obj1 = MatchingItemModel(), obj2 = MatchingItemModel();
    matching.add(obj1);
    matching.add(obj2);
  }

  Future pickImage(index, left) async {
    try {
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if(image == null) return;
      final imageTemp = File(image.path);
      setState(() {
        if(left == 'left') {
          matching[index].leftImage = imageTemp;
        } else {
          matching[index].rightImage = imageTemp;
        }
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
                      MatchingItemModel obj = MatchingItemModel();
                      matching.add(obj);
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
                for(int i=0; i<matching.length; i++)
                  Column(
                    children: [
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${String.fromCharCode(65 + i)}.',
                                  style: setTextStyle(15, FontWeight.w500)),
                              GestureDetector(
                                onTap: () {
                                  matching[i].leftEditor = !matching[i].leftEditor;
                                  setState(() {});
                                },
                                child: Text(
                                  'Switch to ${matching[i].leftEditor? 'basic': 'advance'} editor',
                                  style: setTextStyle(12, FontWeight.w500).copyWith(
                                      decoration: TextDecoration.underline
                                  ),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 15),
                          matching[i].leftEditor?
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
                                    controller: matching[i].leftQuillController,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    direction: Axis.horizontal,
                                  ),
                                  Expanded(
                                    child: QuillHtmlEditor(
                                      controller: matching[i].leftQuillController,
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
                                        matching[i].leftQuillController.getText().then((value) {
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
                            controller: matching[i].leftTextController,
                            decoration: textInputDecoration.copyWith(
                                hintText: 'Write your answer...',
                                hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey)
                            ),
                          ),
                          const SizedBox(height: 10),
                          GestureDetector(
                            onTap: () async {
                              await pickImage(i, 'left');
                            },
                            child: Row(
                              children: [
                                Image.asset('assets/icons/upload_image.png', scale: 3.0),
                                const SizedBox(width: 8),
                                Text('Upload image', style: setTextStyle(14, FontWeight.w500))
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          if(matching[i].leftImage != null)
                            SizedBox(
                              height: 100,
                              child: Image.file(matching[i].leftImage!, fit: BoxFit.cover),
                            ),
                          const SizedBox(height: 15)
                        ],
                      ),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${String.fromCharCode(65 + i)}.',
                                  style: setTextStyle(15, FontWeight.w500)),
                              GestureDetector(
                                onTap: () {
                                  matching[i].rightEditor = !matching[i].rightEditor;
                                  setState(() {});
                                },
                                child: Text(
                                  'Switch to ${matching[i].rightEditor? 'basic': 'advance'} editor',
                                  style: setTextStyle(12, FontWeight.w500).copyWith(
                                      decoration: TextDecoration.underline
                                  ),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 15),
                          matching[i].rightEditor?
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
                                    controller: matching[i].rightQuillController,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    direction: Axis.horizontal,
                                  ),
                                  Expanded(
                                    child: QuillHtmlEditor(
                                      controller: matching[i].rightQuillController,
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
                                        matching[i].rightQuillController.getText().then((value) {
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
                            controller: matching[i].rightTextController,
                            decoration: textInputDecoration.copyWith(
                                hintText: 'Write your answer...',
                                hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey)
                            ),
                          ),
                          const SizedBox(height: 10),
                          GestureDetector(
                            onTap: () async {
                              await pickImage(i, 'right');
                            },
                            child: Row(
                              children: [
                                Image.asset('assets/icons/upload_image.png', scale: 3.0),
                                const SizedBox(width: 8),
                                Text('Upload image', style: setTextStyle(14, FontWeight.w500))
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          if(matching[i].rightImage != null)
                            SizedBox(
                              height: 100,
                              child: Image.file(matching[i].rightImage!, fit: BoxFit.cover),
                            ),
                          const SizedBox(height: 15)
                        ],
                      ),
                    ],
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
        ),
      ),
    );
  }

  addResponses() async {
    List responses = [], responseImages = [], answerImages = [];
    
    for(MatchingItemModel match in matching) {
      Map<String, dynamic> response = {};
      if(match.leftEditor) {
        await match.leftQuillController.getText().then((value) {
          if(value.isNotEmpty) {
            response.addAll({'responseText': value});
          }
        });
      } else {
        if(match.leftTextController.text.isNotEmpty) {
          response.addAll({'responseText': match.leftTextController.text});
        }
      }
      if(match.leftImage !=  null) {
        response.addAll({'isImage': true});
        responseImages.add(match.leftImage);
      } else {
        response.addAll({'isImage': false});
      }

      if(match.rightEditor) {
        await match.rightQuillController.getText().then((value) {
          if(value.isNotEmpty) {
            response.addAll({'answerText': value});
          }
        });
      } else {
        if(match.rightTextController.text.isNotEmpty) {
          response.addAll({'answerText': match.rightTextController.text});
        }
      }
      if(match.rightImage !=  null) {
        response.addAll({'isAnswerImage': true});
        answerImages.add(match.rightImage);
      } else {
        response.addAll({'isAnswerImage': false});
      }
      responses.add(response);
    }

    if(responseImages.isNotEmpty) {
      widget.formData.addAll({'responseImages': responseImages});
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


class MatchingItemModel{
  TextEditingController leftTextController = TextEditingController(), rightTextController = TextEditingController();
  QuillEditorController leftQuillController = QuillEditorController(), rightQuillController = QuillEditorController();
  bool leftEditor = false, rightEditor = false;
  File? leftImage, rightImage;

}
