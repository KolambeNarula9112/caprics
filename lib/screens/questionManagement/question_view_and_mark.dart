import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/questionManagementModels/question_model.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/snackbar.dart';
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
  Map<String, Color> matchedStat = {};
  TextEditingController oneWordAndSubjectiveAnswer = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Map<String, dynamic> matches = {};
  bool leftSelected = false, rightSelected = false;
  TapUpDetails? leftTapUpDetails, rightTapUpDetails;
  int leftIndex = -1, rightIndex = -1;
  // List<TextEditingController> fillControllers = [];
  List<Response> rightShuffledResponses = [];
  List<Response?> draggedItems = [];



  @override
  void initState() {
    super.initState();
    question = widget.question;
    draggedItems = List.filled(widget.question.responses.length, null);
    multiSelectedAnswer = List.filled(question.responses.length, false);
    for(int i=0; i<question.responses.length; i++) {
      rightShuffledResponses.add(question.responses[i]);
    }
    rightShuffledResponses.shuffle();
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
                  Text('Question: ', style: setTextStyle(18, FontWeight.w600)),
                  if(question.questionType != 'Fill')
                    HtmlWidget(html_parser.parse(question.questionText).outerHtml,
                        textStyle: setTextStyle(15, FontWeight.w500))
                  else
                    getFillInBlankWidget(),
                  if (question.questionImage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Align(
                        alignment: Alignment.center,
                        child: Stack(
                          clipBehavior: Clip.none,
                          // alignment: Alignment.center,
                          children: [
                            Container(
                              // color: Colors.cyanAccent,
                              height: 350,
                              width: 250,
                              child: Image.network(
                                question.questionImage ?? '',
                                fit: BoxFit.fitHeight,
                              ),
                            ),
                            for(int i=0; i< (question.extraDetails?.points ?? []).length; i++)
                              CustomPaint(
                                painter: LinePainter(
                                    x1: 0,
                                    y1: double.parse(question.extraDetails?.points[i].y ?? '0') * (350/question.canvasHeight),
                                    x2: double.parse(question.extraDetails?.points[i].x ?? '0') * (250/question.canvasHeight),
                                    y2: double.parse(question.extraDetails?.points[i].y ?? '0') * (350/question.canvasHeight)
                                ),
                              ),

                              // Positioned(
                              //     top: double.parse(question.extraDetails?.points[i].y ?? '0') * (350/question.canvasHeight),
                              //     left:  i%2==0? 0: double.parse(question.extraDetails?.points[i].x ?? '0'),
                              //     right: i%2==0? double.parse(question.extraDetails?.points[i].x ?? '0'): -((Constants.width-260)/2),
                              //     child: Container(
                              //       height: 1,
                              //       decoration: BoxDecoration(
                              //           border: Border.all()
                              //       ),
                              //     )
                              // ),
                          ],
                        ),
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
    question.questionText  = removeAllHtmlTags(question.questionText!);
    for(int i=0; i< (question.questionText ?? '').length; i++) {
      if(question.questionText![i] != " ") {
        tempString += question.questionText![i];
      }
      else if(question.questionText![i] == " " && tempString.isNotEmpty) {
        words.add(tempString);
        tempString = '';
      }
    }
    if(tempString.isNotEmpty) {
      words.add(tempString);
    }
    Widget content = const Text('Fill');
    content = Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for(int i=0; i<words.length; i++)
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('${words[i]} '),
              for(int j=0; j<rightShuffledResponses.length; j++)
                if(rightShuffledResponses[j].responseText == (i+1).toString())
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: DragTarget<Response>(
                      builder: (context, candidateData, rejectedData) {
                        return Container(
                          height: 50,
                          width: 100,
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: saveClicked? (draggedItems[j]?.answerText == rightShuffledResponses[j].answerText? Colors.green: Colors.red):Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.withOpacity(0.2))
                          ),
                          alignment: Alignment.center,
                          child: draggedItems[j] != null?
                          HtmlWidget(
                              html_parser.parse(draggedItems[j]?.answerText ?? '').outerHtml,
                              textStyle: setTextStyle(15, FontWeight.w500)
                          ) :
                          const Text(''),
                        );
                      },
                      onWillAccept: (data) => true,
                      onAccept: (data) {
                        // rightShuffledResponses.removeWhere((element) => element.id == data.id);
                        draggedItems[j] = data;
                        setState(() {
                          debugPrint('draggedItems $draggedItems');
                        });
                        // draggedResponses.add(data);
                      },
                    ),
                  ),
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
        content = ReorderableListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              Response currentResponse = question.responses[index];
              return Padding(
                key: ValueKey('${String.fromCharCode(65 + index)}.'),
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: saveClicked? Colors.transparent: appColorYellow),
                      color: saveClicked? ((index+1).toString() == currentResponse.responseText? Colors.green: Colors.red): Colors.white
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('${String.fromCharCode(65 + index)}.',
                          style: setTextStyle(18, FontWeight.w600)),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          (currentResponse.answerText ?? ''),
                          style: setTextStyle(18, FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            itemCount: question.responses.length,
            onReorder: (oldIndex, newIndex) {
              if(!saveClicked) {
                setState(() {
                  if(oldIndex < newIndex) {
                    newIndex--;
                  }
                  final tile = question.responses.removeAt(oldIndex);
                  question.responses.insert(newIndex, tile);
                });
              }
            }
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
            Positioned(
              top: -160,
              left: -25,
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
                      return const SizedBox.shrink();
                    }
                  }).toList()
              ),
            ),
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
                          onTapUp: saveClicked? null: (tapUp) {
                            leftSelected = true;
                            leftIndex = j;
                            leftTapUpDetails = tapUp;
                            // debugPrint('@@@ left tap point x: ${tapUp.globalPosition.dx} ,y: ${tapUp.globalPosition.dy}');
                            setState(() {
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: !saveClicked? appColorYellow: Colors.transparent),
                                borderRadius: BorderRadius.circular(40),
                                color: saveClicked? matchedStat[e.responseText]: (leftSelected && leftIndex == j)? appColorYellow: Colors.white,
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
                          onTapUp:saveClicked? null: (tapUp) {
                            rightSelected = true;
                            rightIndex = j;
                            rightTapUpDetails = tapUp;
                            // debugPrint('@@@ right tap point x: ${tapUp.globalPosition.dx} ,y: ${tapUp.globalPosition.dy}');

                            if(leftSelected && rightSelected) {
                              matches.addAll({question.responses[leftIndex].responseText!: [leftTapUpDetails, rightTapUpDetails, rightShuffledResponses[rightIndex].answerText]});
                              leftSelected = false; rightSelected = false;
                            }
                            // debugPrint('@#@#@#@#@#@ $matches');
                            setState(() {

                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: !saveClicked? appColorYellow: Colors.transparent),
                                borderRadius: BorderRadius.circular(40),
                                color: saveClicked? matchedStat[e.responseText]: (rightSelected && rightIndex == j)? appColorYellow: Colors.white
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
          ],
        );
        break;
      case 'Fill':
        content = saveClicked?
            const SizedBox.shrink():
            Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            for(int i=0; i< question.responses.length; i++)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Draggable<Response>(
                      data: rightShuffledResponses[i],
                      feedback: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all()
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          child: HtmlWidget(
                              html_parser.parse(rightShuffledResponses[i].answerText).outerHtml,
                              textStyle: setTextStyle(15, FontWeight.w500)
                          )
                      ),
                      childWhenDragging: const SizedBox.shrink(),
                      child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all()
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          child: HtmlWidget(
                              html_parser.parse(rightShuffledResponses[i].answerText).outerHtml,
                              textStyle: setTextStyle(15, FontWeight.w500)
                          )
                      ),
                  ),
                ],
              )
          ],
        );
        break;
      case 'Drag':
        // content =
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
              totalWeightage += (keyword.weightage ?? 0);
              if(oneWordAndSubjectiveAnswer.text.toLowerCase().contains(keyword.name!.toLowerCase())) {
                scoredWeightage += (keyword.weightage ?? 0);
              }
            }
            for(KeywordsAndSentences sentence in (question.extraDetails?.sentences ?? [])) {
              totalWeightage += (sentence.weightage ?? 0);
              if(oneWordAndSubjectiveAnswer.text.toLowerCase().contains(sentence.name!.toLowerCase())) {
                scoredWeightage += (sentence.weightage ?? 0);
              }
            }
          }
        }
        break;
      case 'Match':
        if(matches.isNotEmpty && !saveClicked) {
          saveClicked = true;
          for(var response in question.responses) {
            matchedStat.addAll({response.responseText ?? '': Colors.red});
            if(matches.containsKey(response.responseText)) {
              if(matches[response.responseText][2] == response.answerText) {
                matchedStat.addAll({response.responseText ?? '': Colors.green});
              }
            }
          }
          debugPrint('On matching saved: $matchedStat');
        }
        break;
      case 'Sort':
        saveClicked = true;
        break;
      case 'Fill':
        bool empty = false;
        for(var draggedItem in draggedItems) {
          if(draggedItem == null) {
            empty = true;
            showSnackbar(context, 'Please drag to empty fields');
            break;
          }
        }
        if(!saveClicked && !empty) {
          saveClicked = true;
        }
        break;
    }
    setState(() {});
  }

  String removeAllHtmlTags(String htmlText) {
    RegExp exp = RegExp(
        r"<[^>]*>",
        multiLine: true,
        caseSensitive: true
    );

    return htmlText.replaceAll(exp, '');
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