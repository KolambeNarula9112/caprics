import 'dart:io';
import 'package:ann_quill_html_editor/ann_quill_html_editor.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/drag_and_drop_answer.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/fill_in_the_blanks_answer.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/hotspot_answer.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/match_the_following_answer.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/multi_choice_answer.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/one_word_answer.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/single_choice_answer.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/sort_answer.dart';
import 'package:caprics/screens/questionManagement/answers_by_question_format/subjective_answer.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class Question extends StatefulWidget {
  final Map<String, dynamic> formData;
  const Question({required this.formData, super.key});

  @override
  State<Question> createState() => _QuestionState();
}

class _QuestionState extends State<Question> {

  final QuillEditorController quillController = QuillEditorController();
  String questionText = '';
  List tapPoints = [];
  bool isError = false;


  @override
  void initState() {
    super.initState();
    debugPrint('!@# body ${widget.formData}');
  }

  File? image;
  Future pickImage() async {
    try {
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if(image == null) return;
      final imageTemp = File(image.path);
      setState(() {
        this.image = imageTemp;
      });
      // debugPrint('image: ${this.image!.path}');
    } on PlatformException catch(e) {
      debugPrint('Failed to pick image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Question'),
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
                Container(
                  height: MediaQuery.of(context).size.height*0.5,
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
                          controller: quillController,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          direction: Axis.horizontal,
                        ),
                        Expanded(
                          child: QuillHtmlEditor(
                            controller: quillController,
                            isEnabled: true,
                            minHeight: 500,
                            textStyle: setTextStyle(15, FontWeight.w500),
                            hintText: '',
                            hintTextStyle: setTextStyle(15, FontWeight.w500),
                            hintTextAlign: TextAlign.start,
                            padding: const EdgeInsets.only(left: 10, top: 10),
                            hintTextPadding: const EdgeInsets.only(left: 20),
                            backgroundColor: Colors.white,
                            onFocusChanged: (focus) {
                              debugPrint('has focus $focus');
                              if(mounted) {
                                setState(() {});
                              }
                            },
                            onEditingComplete: (val) {
                              debugPrint('widget text change in on editing complete $val');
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
                const SizedBox(height: 10,),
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
                const SizedBox(height: 10),
                if(image != null)
                  if(widget.formData['questionType'] == 'Hotspot' || widget.formData['questionType'] == 'Drag')
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        GestureDetector(
                          onTapUp: (tapUp) {
                            tapPoints.add([tapUp.localPosition.dx, tapUp.localPosition.dy]);
                            setState(() {});
                          },
                          child: SizedBox(
                            height: 350,
                            width: 250,
                            child: Image.file(image!, fit: BoxFit.cover),
                          ),
                        ),
                        for(int j=0; j< tapPoints.length; j++)
                          Positioned(
                              top: tapPoints[j][1],
                              left:  j%2==0? -((Constants.width-260)/2): tapPoints[j][0],
                              right: j%2==0? 250.0-tapPoints[j][0]: -((Constants.width-260)/2),
                              child: Container(
                                height: 1,
                                decoration: BoxDecoration(
                                    border: Border.all()
                                ),
                              )
                          ),
                        for(int j=0; j< tapPoints.length; j++)
                          Positioned(
                            top: tapPoints[j][1]-14,
                            left: j%2==0? -((Constants.width-250)/2): ((Constants.width-250)/2)+220 ,
                            child: Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(),
                                  color: appColorYellow
                              ),
                              padding: const EdgeInsets.all(3),
                              child: Text('P${j+1}', style: setTextStyle(15, FontWeight.w500)),
                            ),
                          ),

                      ],
                    )
                  else
                    SizedBox(
                      height: 350,
                      width: 250,
                      child: Image.file(image!, fit: BoxFit.cover),
                    ),
                const SizedBox(height: 10),
                Visibility(
                  visible: isError,
                  child: Column(
                    children: [
                      const SizedBox(height: 15),
                      Text(
                        'Question field is missing',
                        style: setTextStyle(14, FontWeight.w500, Colors.red),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: yellowRoundedButton(() async {
                    // nextScreen(context, getAnswerPage());
                    await quillController.getText().then((value) async {
                      if(value.isEmpty) {
                        isError = true;
                        setState(() {});
                      } else {
                        isError = false;
                        if(value.isNotEmpty) {
                          widget.formData.addAll({'questionText': value});
                        }
                        if(image!=null) {
                          widget.formData.addAll({'questionImage': image});
                        }
                        await quillController.getPlainText().then((value) {
                          questionText = value;
                        });
                        nextScreenPushWithoutAnimation(context, getAnswerPage());
                      }
                    });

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

  getAnswerPage() {
    switch(widget.formData['questionType']) {
      case 'Single Select':
        return SingleChoiceAnswer(formData: widget.formData);
      case 'Multi Select':
        return MultiChoiceAnswer(formData: widget.formData);
      case 'One Word':
        return OneWordAnswer(formData: widget.formData);
      case 'Subjective':
        return SubjectiveAnswer(formData: widget.formData);
      case 'Match':
        return MatchTheFollowing(formData: widget.formData);
      case 'Fill':
        return FillInTheBlanks(question: questionText, formData: widget.formData);
      case 'Sort':
        return Sort(formData: widget.formData);
      case 'Drag':
        return DragAndDrop(tapPoints: tapPoints, formData: widget.formData);
      case 'Hotspot':
        return Hotspot(tapPoints: tapPoints, formData: widget.formData);
      default:
        return SingleChoiceAnswer(formData: widget.formData);
    }
  }
}
