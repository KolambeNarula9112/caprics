import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/questionManagement/explanation.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/multiform_step3_widget.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class SubjectiveAnswer extends StatefulWidget {
  final Map<String, dynamic> formData;
  const SubjectiveAnswer({required this.formData, super.key});

  @override
  State<SubjectiveAnswer> createState() => _SubjectiveAnswerState();
}

class _SubjectiveAnswerState extends State<SubjectiveAnswer> {

  List keywords = [], sentences = [];
  TextEditingController maxWordCountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    keywords.add([TextEditingController(), TextEditingController()]);
    sentences.add([TextEditingController(), TextEditingController()]);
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
              mainAxisSize: MainAxisSize.min,
              children: [
                const MultiformStep3Widget(),
                Text(
                  'Max Word Count',
                  style: setTextStyle(16, FontWeight.w600),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: maxWordCountController,
                  decoration: textInputDecoration.copyWith(
                      hintText: 'Enter max word count',
                      hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Possible Keywords',
                      style: setTextStyle(16, FontWeight.w600),
                    ),
                    IconButton(
                        onPressed: () {
                          keywords.add([TextEditingController(), TextEditingController()]);
                          setState(() {});
                        },
                        icon: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: appColorYellow
                            ),
                            child: const Icon(Icons.add, color: Colors.white, size: 25)
                        )
                    )
                  ],
                ),
                const SizedBox(height: 5),
                for(int i=0; i<keywords.length; i++)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Keyword', style: setTextStyle(14, FontWeight.w500),),
                                const SizedBox(height: 4),
                                TextFormField(
                                  controller: keywords[i][0],
                                  decoration: textInputDecoration.copyWith(
                                    hintText: 'Enter keyword',
                                    hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 15),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Weightage', style: setTextStyle(14, FontWeight.w500),),
                                const SizedBox(height: 4),
                                TextFormField(
                                  controller: keywords[i][1],
                                  decoration: textInputDecoration.copyWith(
                                      hintText: 'Enter weightage',
                                      hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey),
                                      suffixIcon: Icon(Icons.percent, color: Colors.grey[350], size: 18)
                                  ),
                                  keyboardType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),
                          if(keywords.length > 1)
                            IconButton(
                                visualDensity: const VisualDensity(horizontal: -4),
                                onPressed: () {
                                  keywords.removeAt(i);
                                  setState(() {});
                                },
                                icon: Container(
                                    decoration: const BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle
                                    ),
                                    child: const Icon(Icons.remove)
                                )
                            ),
                        ],
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Possible Sentences',
                      style: setTextStyle(16, FontWeight.w600),
                    ),
                    IconButton(
                        onPressed: () {
                          sentences.add([TextEditingController(), TextEditingController()]);
                          setState(() {});
                        },
                        icon: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: appColorYellow
                            ),
                            child: const Icon(Icons.add, color: Colors.white, size: 25)
                        )
                    )
                  ],
                ),
                const SizedBox(height: 5),
                for(int i=0; i<sentences.length; i++)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Sentence', style: setTextStyle(14, FontWeight.w500),),
                            const SizedBox(height: 4),
                            TextFormField(
                              controller: sentences[i][0],
                              decoration: textInputDecoration.copyWith(
                                hintText: 'Enter sentence',
                                hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 15),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Weightage', style: setTextStyle(14, FontWeight.w500),),
                            const SizedBox(height: 4),
                            TextFormField(
                              controller: sentences[i][1],
                              decoration: textInputDecoration.copyWith(
                                  hintText: 'Enter weightage',
                                  hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey),
                                  suffixIcon: Icon(Icons.percent, color: Colors.grey[350], size: 18)
                              ),
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                      if(sentences.length > 1)
                        IconButton(
                            visualDensity: const VisualDensity(horizontal: -4),
                            onPressed: () {
                              sentences.removeAt(i);
                              setState(() {});
                            },
                            icon: Container(
                                decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle
                                ),
                                child: const Icon(Icons.remove)
                            )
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

  addResponses() {
    Map<String, dynamic> extraDetails = {};
    List keywordsObjects = [], sentencesObjects = [];
    
    if(maxWordCountController.text.isNotEmpty) {
      extraDetails.addAll({"maxWordCount": maxWordCountController.text});
    }
    for(var keyword in keywords) {
      Map<String, String> objMap = {};
      if(keyword[0].text.isNotEmpty) {
        objMap.addAll({'name': keyword[0].text});
      }
      if(keyword[1].text.isNotEmpty) {
        objMap.addAll({'weightage': keyword[1].text});
      }
      keywordsObjects.add(objMap);
    }

    for(var sentence in sentences) {
      Map<String, String> objMap = {};
      if(sentence[0].text.isNotEmpty) {
        objMap.addAll({'name': sentence[0].text});
      }
      if(sentence[1].text.isNotEmpty) {
        objMap.addAll({'weightage': sentence[1].text});
      }
      sentencesObjects.add(objMap);
    }

    if(keywordsObjects.isNotEmpty) {
      extraDetails.addAll({"keywords": keywordsObjects});
    }

    if(sentencesObjects.isNotEmpty) {
      extraDetails.addAll({"sentences": sentencesObjects});
    }

    if(extraDetails.isNotEmpty) {
      widget.formData.addAll({"extraDetails": extraDetails});
    }

    nextScreenPushWithoutAnimation(context, Explanation(formData: widget.formData));
  }

}
