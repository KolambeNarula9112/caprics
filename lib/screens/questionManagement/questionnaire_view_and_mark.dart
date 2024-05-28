import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/questionManagementModels/question_model.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' as html_parser;


class QuestionnaireViewAndMark extends StatefulWidget {
  final QuestionModel question;
  const QuestionnaireViewAndMark({required this.question, super.key});

  @override
  State<QuestionnaireViewAndMark> createState() => _QuestionnaireViewAndMarkState();
}

class _QuestionnaireViewAndMarkState extends State<QuestionnaireViewAndMark> with SingleTickerProviderStateMixin {

  // late final TabController tabController;
  late final QuestionModel question;
  int singleSelectAnswer = -1;
  bool saveClicked = false;
  List<bool> multiSelectedAnswer = [];

  @override
  void initState() {
    super.initState();
    question = widget.question;
    multiSelectedAnswer = List.filled(question.responses.length, false);
    // tabController = TabController(length: 16, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, '', addHint: true, addHintFunction: addHintFunction),
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
          ],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TabBar(
                  //     tabAlignment: TabAlignment.center,
                  //     controller: tabController,
                  //     isScrollable: true,
                  //     splashFactory: NoSplash.splashFactory,
                  //     dividerColor: Colors.transparent,
                  //     indicatorColor: Colors.transparent,
                  //     indicatorWeight: 0.1,
                  //     padding: const EdgeInsets.symmetric(horizontal: 15),
                  //     labelPadding: const EdgeInsets.symmetric(horizontal: 5),
                  //     labelColor: Colors.black,
                  //     labelStyle: setTextStyle(12, FontWeight.w600),
                  //     unselectedLabelStyle: setTextStyle(12, FontWeight.w400),
                  //     indicatorSize: TabBarIndicatorSize.label,
                  //     indicatorPadding: EdgeInsets.zero,
                  //     indicator: BoxDecoration(
                  //         color: appColorYellow,
                  //         shape: BoxShape.circle,
                  //         // borderRadius: BorderRadius.circular(100)
                  //     ),
                  //     onTap: (index) {
                  //       setState(() {});
                  //     },
                  //     tabs: [
                  //       for(int i=0; i<16; i++)
                  //         Container(
                  //             decoration: BoxDecoration(
                  //                 shape: BoxShape.circle,
                  //                 border: Border.all(color: appColorYellow)
                  //             ),
                  //             padding: const EdgeInsets.all(20),
                  //             child: Text('${i+1}')
                  //         )
                  //     ]
                  //
                  // ),
                  // Flexible(child: QuestionView(questionNo: tabController.index))
                  Text('Question: ', style: setTextStyle(18, FontWeight.w600)),
                  HtmlWidget(
                      html_parser.parse(
                          question.questionText).outerHtml,
                      textStyle: setTextStyle(15, FontWeight.w500)
                  ),
                  if(question.questionImage != null)
                    SizedBox(
                      height: 200,
                      child: Image.network(
                        question.questionImage ?? '',
                        fit: BoxFit.contain,
                      ),
                    ),
                  const SizedBox(height: 10),
                  optionsWidget(),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: yellowRoundedButton(() {
                      markAnswer();
                    }, 'Save'),
                  ),
                  const SizedBox(height: 30),

                  Visibility(
                      visible: saveClicked && (question.explanationText != null || question.explanationImage != null),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explanation',
                            style: setTextStyle(18, FontWeight.w600),
                          ),
                          if(question.explanationText != null)
                            HtmlWidget(
                                html_parser.parse(
                                    question.explanationText).outerHtml,
                                textStyle: setTextStyle(15, FontWeight.w500)
                            ),
                          if(question.explanationImage != null)
                            const SizedBox(height: 10),
                          if(question.explanationImage != null)
                            SizedBox(
                              height: 200,
                              child: Image.network(
                                question.explanationImage ?? '',
                                fit: BoxFit.contain,
                              ),
                            ),
                        ],
                      )
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget optionsWidget() {
    Widget content = Container(height: 20, width: double.maxFinite, color: Colors.red, child: Text(question.questionType ?? ''),);
    switch (question.questionType) {
      case 'Single Select':
        content = Column(
          children: question.responses.map((e) {
            int j = question.responses.indexOf(e);
            return GestureDetector(
              onTap: saveClicked?null: () {
                setState(() {
                  singleSelectAnswer = j;
                });
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 5, right: 5, top: 20, bottom: 0),
                child: Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: appColorYellow),
                      borderRadius: BorderRadius.circular(40),
                    color: saveClicked?
                    ((!e.isCorrect && singleSelectAnswer == j)? appColorRed: (e.isCorrect? appColorGreen: Colors.transparent)):
                    singleSelectAnswer == j? appColorYellow: Colors.transparent
                  ),
                  padding: const EdgeInsets.only(left: 15, top: 10, bottom: 10, right: 4),
                  child: Row(
                    children: [
                      Text(
                          '${String.fromCharCode(65+j)}.',
                          style: setTextStyle(18, FontWeight.w600)),
                      const SizedBox(width: 10),
                      Flexible(
                        child: HtmlWidget(
                          html_parser.parse(
                              e.responseText).outerHtml,
                          textStyle: setTextStyle(18, FontWeight.w500)
                        ),
                      ),
                      // Text('Assam', style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
        break;
      case 'Multi Select':
        content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: question.responses.map((e) {
                int j = question.responses.indexOf(e);
                return GestureDetector(
                  onTap: saveClicked? null: () {
                    setState(() {
                      multiSelectedAnswer[j] = !multiSelectedAnswer[j];
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5, right: 5, top: 20, bottom: 0),
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: appColorYellow),
                          borderRadius: BorderRadius.circular(40),
                          color: saveClicked?
                          ((!e.isCorrect && multiSelectedAnswer[j])? appColorRed: (e.isCorrect? appColorGreen: Colors.transparent)
                          ):
                          multiSelectedAnswer[j]? appColorYellow: Colors.transparent
                      ),
                      padding: const EdgeInsets.only(left: 15, top: 10, bottom: 10, right: 4),
                      child: Row(
                        children: [
                          Text(
                              '${String.fromCharCode(65+j)}.',
                              style: setTextStyle(18, FontWeight.w600)),
                          const SizedBox(width: 10),
                          Flexible(
                            child: HtmlWidget(
                                html_parser.parse(
                                    e.responseText).outerHtml,
                                textStyle: setTextStyle(18, FontWeight.w500)
                            ),
                          ),
                          // Text('Assam', style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            )
          ],
        );
    }

    return content;
  }

  markAnswer() {
    switch(question.questionType) {
      case 'Single Select':
        if(singleSelectAnswer != -1) {
          saveClicked = true;
          setState(() {});
        }
        break;
      case 'Multi Select':
        if(multiSelectedAnswer.contains(true)) {
          saveClicked = true;
          setState(() {});
        }

    }
  }

  addHintFunction() {

  }
}
