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

class Sort extends StatefulWidget {
  final Map<String, dynamic> formData;
  const Sort({required this.formData, super.key});

  @override
  State<Sort> createState() => _SortState();
}

class _SortState extends State<Sort> {

  List sortingItems = [];
  List<String> selectedOrder = [];

  @override
  void initState() {
    super.initState();
    File? image;
    sortingItems.add([QuillEditorController(), TextEditingController(), false, image, 1]);
    selectedOrder.add('A');
  }


  Future pickImage(index) async {
    try {
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if(image == null) return;
      final imageTemp = File(image.path);
      setState(() {
        sortingItems[index][3] = imageTemp;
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MultiformStep3Widget(),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        File? image;
                        sortingItems.add([QuillEditorController(), TextEditingController(), false, image, sortingItems.length+1]);
                        selectedOrder.add(String.fromCharCode(65+sortingItems.length-1));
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
                ),
                Column(
                  children: sortingItems.map((e) {
                    int i = sortingItems.indexOf(e);
                    return Column(
                      children: [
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
                      ],
                    );
                  }).toList(),
                ),
                const SizedBox(height: 15),
                Text('Correct Sorting Order', style: setTextStyle(15, FontWeight.w600)),
                const SizedBox(height: 15),
                Wrap(
                  direction: Axis.horizontal,
                  runSpacing: 10,
                  children: [
                    for(int i=0; i<selectedOrder.length; i++)
                      DropdownButton2(
                        isExpanded: true,
                        underline: Container(),
                        value: selectedOrder[i],
                        buttonStyleData: buttonStyleData,
                        iconStyleData: const IconStyleData(
                            icon: Icon(Icons.keyboard_arrow_down_rounded)
                        ),
                        hint: Text(
                          'Select Order',
                          style: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                        ),
                        dropdownStyleData: const DropdownStyleData(
                            maxHeight: 150
                        ),
                        items: [
                          for(int i=0; i<sortingItems.length; i++)
                            DropdownMenuItem(
                                value: String.fromCharCode(65+i),
                                child: Text(
                                  String.fromCharCode(65+i),
                                  style: setTextStyle(16.0, FontWeight.w400),
                                )
                            )
                        ],
                        onChanged: (val) {
                          setState(() {
                            debugPrint('!@#!@# $val');
                            sortingItems[i][4] = i+1;
                            debugPrint('!@#!@# $sortingItems');
                            selectedOrder[i] = val!;
                            debugPrint('!@#!@# $selectedOrder');
                          });
                        },
                      )
                  ]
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

  addResponses() async{
    List responses = [], answerImages = [];
    for(var sort in sortingItems) {
      Map<String, dynamic> response = {};
      if(sort[2]) {
        await sort[0].getText.then((val) {
          if(val.isNotEmpty) {
            response.addAll({'answerText': val});
          }
        });
      } else {
        if(sort[1].text.isNotEmpty) {
          response.addAll({'answerText': sort[1].text});
        }
      }
      response.addAll({'responseText': sort[4]});
      if(sort[3] != null) {
        response.addAll({'isAnswerImage': true});
        answerImages.add(sort[3]);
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
