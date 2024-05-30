import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/questionManagementModels/question_model.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' as html_parser;

class QuestionViewAndMark extends StatefulWidget {
  final QuestionModel question;

  const QuestionViewAndMark({required this.question, super.key});

  @override
  State<QuestionViewAndMark> createState() =>
      _QuestionViewAndMarkState();
}

class _QuestionViewAndMarkState extends State<QuestionViewAndMark>
    with SingleTickerProviderStateMixin {
  late final QuestionModel question;
  bool saveClicked = false;
  int singleSelectAnswer = -1;
  double totalWeightage = 0, scoredWeightage = 0;
  List<bool> multiSelectedAnswer = [];
  TextEditingController oneWordAndSubjectiveAnswer = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Map<String, dynamic> matches = {};
  bool leftSelected = false, rightSelected = false;
  TapUpDetails? leftTapUpDetails, rightTapUpDetails;
  int leftIndex = -1, rightIndex = -1;

  List<Response> rightShuffledResponses = [];


  @override
  void initState() {
    super.initState();
    question = widget.question;
    multiSelectedAnswer = List.filled(question.responses.length, false);
    for(int i=0; i<question.responses.length; i++) {
      rightShuffledResponses.add(question.responses[i]);
    }
    rightShuffledResponses.shuffle();
    // tabController = TabController(length: 16, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, '',
          addHint: true, addHintFunction: addHintFunction),
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [],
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
                  if(question.questionType != 'Fill')
                    HtmlWidget(html_parser.parse(question.questionText).outerHtml,
                        textStyle: setTextStyle(15, FontWeight.w500))
                  else
                    getFillInBlankWidget(),
                  if (question.questionImage != null)
                    SizedBox(
                      height: 200,
                      child: Image.network(
                        question.questionImage ?? '',
                        fit: BoxFit.contain,
                      ),
                    ),
                  const SizedBox(height: 20),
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
                      visible: saveClicked &&
                          (question.explanationText != null ||
                              question.explanationImage != null),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explanation',
                            style: setTextStyle(18, FontWeight.w600),
                          ),
                          if (question.explanationText != null)
                            HtmlWidget(
                                html_parser
                                    .parse(question.explanationText)
                                    .outerHtml,
                                textStyle: setTextStyle(15, FontWeight.w500)),
                          if (question.explanationImage != null)
                            const SizedBox(height: 10),
                          if (question.explanationImage != null)
                            SizedBox(
                              height: 200,
                              child: Image.network(
                                question.explanationImage ?? '',
                                fit: BoxFit.contain,
                              ),
                            ),
                        ],
                      )),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget getFillInBlankWidget() {
    List<String> words = [];
    String tempString = '';
    for(int i=0; i< (question.questionText ?? '').length; i++) {
      if(question.questionText![i] != " ") {
        tempString += question.questionText![i];
      }
      else if(question.questionText![i] == " " && tempString.isNotEmpty) {
        words.add(tempString);
        tempString = '';
      }
    }
    List<TextEditingController> fillControllers =
        List.filled(question.responses.length, TextEditingController());
    int controllerIndex = 0;
    Widget content = const Text('Fill');
    content = Wrap(
      children: [
        for(int i=0; i<words.length; i++)
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              for(var response in question.responses)
                if(response.responseText == i.toString())
                  TextFormField(
                    controller: fillControllers[controllerIndex],
                    decoration: textInputDecoration.copyWith(
                        hintText: '',
                      constraints: BoxConstraints(
                        maxWidth: 120
                      )
                    ),
                  ),
              Text(words[i])
            ],
          )

      ],
    );
    return content;
  }


  Widget optionsWidget() {
    Widget content = Container(
      height: 20,
      width: double.maxFinite,
      color: Colors.red,
      child: Text(question.questionType ?? ''),
    );
    switch (question.questionType) {
      case 'Single Select':
        content = Column(
          children: question.responses.map((e) {
            int j = question.responses.indexOf(e);
            return GestureDetector(
              onTap: saveClicked
                  ? null
                  : () {
                      setState(() {
                        singleSelectAnswer = j;
                      });
                    },
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 5, right: 5, top: 20, bottom: 0),
                child: Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: appColorYellow),
                      borderRadius: BorderRadius.circular(40),
                      color: saveClicked
                          ? ((!e.isCorrect && singleSelectAnswer == j)
                              ? appColorRed
                              : (e.isCorrect
                                  ? appColorGreen
                                  : Colors.transparent))
                          : singleSelectAnswer == j
                              ? appColorYellow
                              : Colors.transparent),
                  padding: const EdgeInsets.only(
                      left: 15, top: 10, bottom: 10, right: 4),
                  child: Row(
                    children: [
                      Text('${String.fromCharCode(65 + j)}.',
                          style: setTextStyle(18, FontWeight.w600)),
                      const SizedBox(width: 10),
                      Flexible(
                        child: HtmlWidget(
                            html_parser.parse(e.responseText).outerHtml,
                            textStyle: setTextStyle(18, FontWeight.w500)),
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
                  onTap: saveClicked
                      ? null
                      : () {
                          setState(() {
                            multiSelectedAnswer[j] = !multiSelectedAnswer[j];
                          });
                        },
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 5, right: 5, top: 20, bottom: 0),
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: appColorYellow),
                          borderRadius: BorderRadius.circular(40),
                          color: saveClicked
                              ? ((!e.isCorrect && multiSelectedAnswer[j])
                                  ? appColorRed
                                  : (e.isCorrect
                                      ? appColorGreen
                                      : Colors.transparent))
                              : multiSelectedAnswer[j]
                                  ? appColorYellow
                                  : Colors.transparent),
                      padding: const EdgeInsets.only(
                          left: 15, top: 10, bottom: 10, right: 4),
                      child: Row(
                        children: [
                          Text('${String.fromCharCode(65 + j)}.',
                              style: setTextStyle(18, FontWeight.w600)),
                          const SizedBox(width: 10),
                          Flexible(
                            child: HtmlWidget(
                                html_parser.parse(e.responseText).outerHtml,
                                textStyle: setTextStyle(18, FontWeight.w500)),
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
        break;
      case 'One Word':
        content = Column(
          children: [
            TextFormField(
              enabled: !saveClicked,
              controller: oneWordAndSubjectiveAnswer,
              decoration: textInputDecoration.copyWith(
                  hintText: 'Write your answer...',
                  hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey),
                  filled: true,
                  fillColor: saveClicked
                      ? (oneWordAndSubjectiveAnswer.text == question.responses[0].answerText
                          ? appColorGreen
                          : appColorRed)
                      : Colors.transparent),
            ),
          ],
        );
        break;
      case 'Sort':
        content = ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: question.responses.length,
          itemBuilder: (context, index) {
            Response currentResponse = question.responses[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: appColorYellow)
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  children: [
                    Text('${String.fromCharCode(65 + index)}.',
                        style: setTextStyle(18, FontWeight.w600)),
                    const SizedBox(width: 10),
                    Text(
                        currentResponse.answerText ?? '',
                      style: setTextStyle(18, FontWeight.w500),
                    ),
                  ],
                ),
              ),
            );
          },
        );
        break;
      case 'Subjective':
        content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: formKey,
              child: TextFormField(
                enabled: !saveClicked,
                controller: oneWordAndSubjectiveAnswer,
                decoration: textInputDecoration.copyWith(
                    hintText: 'Write your answer...',
                    hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey),
                    filled: true,
                    fillColor: saveClicked
                        ? (((scoredWeightage/totalWeightage)*100) > 70.0
                        ? appColorGreen
                        : appColorRed)
                        : Colors.transparent
                ),
                validator: (val) {
                  List words = [];
                  String tempString = '';
                  for(int i=0; i<val!.length; i++) {
                    if(val[i] != " ") {
                      tempString += val[i];
                    }
                    else if(val[i] == " " && tempString.isNotEmpty) {
                      words.add(tempString);
                      tempString = '';
                    }
                  }
                  if(words.length > (question.extraDetails?.maxWordCount ?? 0)) {
                    return 'Maximum word limit is ${question.extraDetails?.maxWordCount}';
                  }
                  return null;
                },
              ),
            ),
            Visibility(
              visible: saveClicked,
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  Text(
                    'Your Score: $scoredWeightage/$totalWeightage',
                    style: setTextStyle(18, FontWeight.w600),
                  )
                ],
              ),
            )

          ],
        );
        break;
      case 'Match':
        content = Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: question.responses.map((e) {
                int j = question.responses.indexOf(e);
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      flex: 7,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: GestureDetector(
                          onTapUp: (tapUp) {
                            leftSelected = true;
                            leftIndex = j;
                            leftTapUpDetails = tapUp;
                            debugPrint('@@@ left tap point x: ${tapUp.globalPosition.dx} ,y: ${tapUp.globalPosition.dy}');
                            setState(() {
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: appColorYellow),
                                borderRadius: BorderRadius.circular(40),
                                color: (leftSelected && leftIndex == j)? appColorYellow: Colors.white,
                            ),
                            padding: const EdgeInsets.only(
                                left: 15, top: 10, bottom: 10, right: 8),
                            child: Row(
                              children: [
                                Text('${String.fromCharCode(65 + j)}.',
                                    style: setTextStyle(18, FontWeight.w600)),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: HtmlWidget(
                                      html_parser.parse(e.responseText ?? '').outerHtml,
                                      textStyle: setTextStyle(18, FontWeight.w500)),
                                ),
                                // Text('Assam', style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Expanded(
                      flex: 3,
                      child: SizedBox(),
                    ),
                    Expanded(
                      flex: 7,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: GestureDetector(
                          onTapUp: (tapUp) {
                            rightSelected = true;
                            rightIndex = j;
                            rightTapUpDetails = tapUp;
                            debugPrint('@@@ right tap point x: ${tapUp.globalPosition.dx} ,y: ${tapUp.globalPosition.dy}');

                            if(leftSelected && rightSelected) {
                              matches.addAll({question.responses[leftIndex].responseText!: [leftTapUpDetails, rightTapUpDetails, rightShuffledResponses[rightIndex].answerText]});
                              leftSelected = false; rightSelected = false;
                            }
                            debugPrint('@#@#@#@#@#@ $matches');
                            setState(() {

                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: appColorYellow),
                                borderRadius: BorderRadius.circular(40),
                                color: (rightSelected && rightIndex == j)? appColorYellow: Colors.white
                            ),
                            padding: const EdgeInsets.only(
                                left: 15, top: 10, bottom: 10, right: 8),
                            child: Row(
                              children: [
                                Text('${String.fromCharCode(65 + j)}.',
                                    style: setTextStyle(18, FontWeight.w600)),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: HtmlWidget(
                                      html_parser.parse(rightShuffledResponses[j].answerText ?? '').outerHtml,
                                      textStyle: setTextStyle(18, FontWeight.w500)),
                                ),
                                // Text('Assam', style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
            Positioned(
              top: 0,
              child: Column(
                  children: question.responses.map((e){
                    if(matches.keys.contains(e.responseText)) {
                      return  CustomPaint(
                        painter: LinePainter(
                            x1: matches[e.responseText][0].globalPosition.dx,
                            y1: matches[e.responseText][0].globalPosition.dy,
                            x2: matches[e.responseText][1].globalPosition.dx,
                            y2: matches[e.responseText][1].globalPosition.dy),
                      );
                    }
                    else {
                      return SizedBox.shrink();
                    }
                  }).toList()
              ),
            )
          ],
        );
        break;
      case 'Fill':
        content = Column(
          children: [
            HtmlWidget(
                html_parser.parse(question.responses[0].responseText).outerHtml,
                textStyle: setTextStyle(18, FontWeight.w500)
            ),
          ],
        );
        break;
    }

    return content;
  }

  markAnswer() {
    switch (question.questionType) {
      case 'Single Select':
        if (singleSelectAnswer != -1) {
          saveClicked = true;
        }
        break;
      case 'Multi Select':
        if (multiSelectedAnswer.contains(true)) {
          saveClicked = true;
        }
        break;
      case 'One Word':
        if (oneWordAndSubjectiveAnswer.text.isNotEmpty ||
            (question.responses[0].answerText?.isEmpty ?? false)) {
          saveClicked = true;
        }
        break;
      case 'Subjective':
        if(oneWordAndSubjectiveAnswer.text.isNotEmpty && !saveClicked) {
          if(formKey.currentState!.validate()) {
            saveClicked = true;
            for(KeywordsAndSentences keyword in (question.extraDetails?.keywords ?? [])) {
              totalWeightage += keyword.weightage!;
              if(oneWordAndSubjectiveAnswer.text.toLowerCase().contains(keyword.name!.toLowerCase())) {
                scoredWeightage += keyword.weightage!;
              }
            }
            for(KeywordsAndSentences sentence in (question.extraDetails?.sentences ?? [])) {
              totalWeightage += sentence.weightage!;
              if(oneWordAndSubjectiveAnswer.text.toLowerCase().contains(sentence.name!.toLowerCase())) {
                scoredWeightage += sentence.weightage!;
              }
            }
          }
        }
        break;
    }
    setState(() {});
  }

  addHintFunction() {}
}


class LinePainter extends CustomPainter {
  final double x1, y1, x2, y2;

  LinePainter({
    required this.x1,
    required this.y1,
    required this.x2,
    required this.y2
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;

    // Define the starting and ending points of the line
    Offset startPoint = Offset(x1, y1); // Point A
    Offset endPoint = Offset(x2, y2); // Point B

    // Draw the line
    canvas.drawLine(startPoint, endPoint, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}