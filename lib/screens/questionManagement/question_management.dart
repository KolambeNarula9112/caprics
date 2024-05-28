import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/questionManagementModels/question_model.dart';
import 'package:caprics/screens/questionManagement/create_new_question.dart';
import 'package:caprics/screens/questionManagement/questionnaire_view_and_mark.dart';
import 'package:caprics/services/questionManagement/get_all_questions.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' as html_parser;

class QuestionManagement extends StatefulWidget {
  const QuestionManagement({super.key});

  @override
  State<QuestionManagement> createState() => _QuestionManagementState();
}

class _QuestionManagementState extends State<QuestionManagement> {

  late Future allQuestionsFuture;

  @override
  void initState() {
    super.initState();
    allQuestionsFuture = getAllQuestions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Question Management', search: true, filter: true),
      body: FutureBuilder(
        future: allQuestionsFuture,
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: getCircularProgressIndicator());
          }
          else if(!snapshot.hasData || snapshot.hasError) {
            return SafeArea(
              child: Text(
                'Failed to load!',
                style: setTextStyle(18, FontWeight.w600),
              ),
            );
          }
          List<QuestionModel> questions = snapshot.data;
          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          onPressed: () {
                            nextScreen(context, const CreateNewQuestion());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: appColorYellow,
                          ),
                          child: Text('+ Add', style: setTextStyle(15, FontWeight.w600)),
                        )
                    ),
                  ),
                  Column(
                    children: questions.map((question) {
                      String conceptName = '';
                      if(question.topicModel != null) {
                        for(var concept in question.topicModel!.concepts) {
                          if(concept.id == question.concept) {
                            conceptName = concept.conceptName!;
                          }
                        }
                      }
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                nextScreen(context, QuestionnaireViewAndMark(question: question));
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      width: double.maxFinite,
                                      decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.grey.withOpacity(0.5),
                                                spreadRadius: 1,
                                                blurRadius: 20
                                            )
                                          ],
                                          borderRadius: BorderRadius.circular(10),
                                          color: Colors.white
                                      ),
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '',
                                            style: setTextStyle(12, FontWeight.w500, appColorYellow),
                                          ),
                                          HtmlWidget(
                                            html_parser.parse(
                                                question.questionText).outerHtml,
                                            textStyle: const TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500
                                            ),
                                          ),
                                          if(question.topicModel != null)
                                            Text(
                                              question.topicModel?.topicName ?? '',
                                              style: setTextStyle(12, FontWeight.w500),
                                            ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(
                                                    color: appColorBabyPinkDark,
                                                    borderRadius: BorderRadius.circular(25)
                                                ),
                                                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                child: Text(question.questionType ?? '', style: setTextStyle(13, FontWeight.w500)),
                                              ),
                                              const SizedBox(width: 15),
                                              if(conceptName.isNotEmpty)
                                                Container(
                                                  decoration: BoxDecoration(
                                                      color: appColorSeaBlueLight,
                                                      borderRadius: BorderRadius.circular(25)
                                                  ),
                                                  // padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                  child: Row(
                                                    children: [
                                                      // CircleAvatar(
                                                      //   backgroundImage: AssetImage('assets/logo.png'),
                                                      //   radius: 15,
                                                      // ),
                                                      Padding(
                                                        padding: const EdgeInsets.only(top: 5, bottom: 5, right: 10, left: 5),
                                                        child: Text(conceptName, style: setTextStyle(13, FontWeight.w500)),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                            ],
                                          ),

                                        ],
                                      ),
                                    ),
                                    if(question.taxonomy != null)
                                      Positioned(
                                        top: -15,
                                        right: 0,
                                        child: Stack(
                                          alignment: Alignment.centerRight,
                                          clipBehavior: Clip.none,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                    decoration: BoxDecoration(
                                                        color: getColorFromHexString(question.taxonomy?.colorCode ??''),
                                                        shape: BoxShape.circle),
                                                    padding: const EdgeInsets.all(6),
                                                    child: Image.network(
                                                        (question.taxonomy?.fileName ?? '').contains('s3')?
                                                        question.taxonomy?.fileName ?? '' :
                                                        Constants.capricsUploadsAPI + (question.taxonomy?.fileName ?? ''),
                                                      height: 22,
                                                      width: 22,                                                   )
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(
                                                      color: getColorFromHexString(question.taxonomy?.colorCode ??''),
                                                      borderRadius: const BorderRadius.only(
                                                          topRight: Radius.circular(6))),
                                                  alignment: AlignmentDirectional.centerEnd,
                                                  padding: const EdgeInsets.all(4),
                                                  child: Text(
                                                    question.taxonomy?.name ?? '',
                                                    style: setTextStyle(
                                                        11.5, FontWeight.w400, Colors.white),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Container(
                                              decoration: BoxDecoration(
                                                  color: getColorFromHexString(question.taxonomy?.colorCode ??''),
                                                  borderRadius: const BorderRadius.only(
                                                      topRight: Radius.circular(6))),
                                              alignment: AlignmentDirectional.centerEnd,
                                              padding: const EdgeInsets.only(
                                                  top: 4, bottom: 4, right: 4, left: 9),
                                              child: Text(
                                                question.taxonomy?.name ?? '',
                                                style:
                                                setTextStyle(11.5, FontWeight.w400, Colors.white),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  )

                ],
              ),
            ),
          );
        },

      ),
    );
  }
}
