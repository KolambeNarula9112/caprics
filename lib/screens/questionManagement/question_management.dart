import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/questionManagement/create_new_question.dart';
import 'package:caprics/screens/questionManagement/questionnaire_view_and_mark.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class QuestionManagement extends StatefulWidget {
  const QuestionManagement({super.key});

  @override
  State<QuestionManagement> createState() => _QuestionManagementState();
}

class _QuestionManagementState extends State<QuestionManagement> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Question Management', search: true, filter: true),
      body: SafeArea(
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
              for(int i=0; i<11; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        nextScreen(context, const QuestionnaireViewAndMark());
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
                                    '123456789',
                                    style: setTextStyle(12, FontWeight.w500, appColorYellow),
                                  ),
                                  Text(
                                      'What are things made of',
                                    style: setTextStyle(15, FontWeight.w500),
                                  ),
                                  Text(
                                    'Lorem ipsum',
                                    style: setTextStyle(12, FontWeight.w500),
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: appColorBabyPinkDark,
                                          borderRadius: BorderRadius.circular(25)
                                        ),
                                        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                        child: Text('MCQ', style: setTextStyle(13, FontWeight.w500)),
                                      ),
                                      const SizedBox(width: 15),
                                      Container(
                                        decoration: BoxDecoration(
                                            color: appColorSeaBlueLight,
                                            borderRadius: BorderRadius.circular(25)
                                        ),
                                        // padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                        child: Row(
                                          children: [
                                            CircleAvatar(
                                              backgroundImage: AssetImage('assets/logo.png'),
                                              radius: 15,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 5, bottom: 5, right: 10, left: 5),
                                              child: Text('3 Topic', style: setTextStyle(13, FontWeight.w500)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                ],
                              ),
                            ),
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
                                            color: appColorBlue,
                                            shape: BoxShape.circle),
                                        padding: const EdgeInsets.all(6),
                                        child: Icon(Icons.lightbulb, color: Colors.white)
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                            color: appColorBlue,
                                            borderRadius: const BorderRadius.only(
                                                topRight: Radius.circular(6))),
                                        alignment: AlignmentDirectional.centerEnd,
                                        padding: const EdgeInsets.all(4),
                                        child: Text(
                                          'Understanding',
                                          style: setTextStyle(
                                              11.5, FontWeight.w400, Colors.white),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: appColorBlue,
                                        borderRadius: const BorderRadius.only(
                                            topRight: Radius.circular(6))),
                                    alignment: AlignmentDirectional.centerEnd,
                                    padding: const EdgeInsets.only(
                                        top: 4, bottom: 4, right: 4, left: 9),
                                    child: Text(
                                      'Understanding',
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
              )
            ],
          ),
        )
      ),
    );
  }
}
