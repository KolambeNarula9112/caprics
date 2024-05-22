import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class QuestionView extends StatefulWidget {
  final int questionNo;
  const QuestionView({required this.questionNo, super.key});

  @override
  State<QuestionView> createState() => _QuestionViewState();
}

class _QuestionViewState extends State<QuestionView> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 50),
          Text(
            '${widget.questionNo+1}.',
            style: setTextStyle(24, FontWeight.w600),
          ),
          const SizedBox(height: 10),
          Text(
            'Among The following States of India, which one has the oldest rock formations in th  country?',
            style: setTextStyle(20, FontWeight.w600),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5, top: 20, bottom: 0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: appColorYellow),
                borderRadius: BorderRadius.circular(77)
              ),
              padding: const EdgeInsets.only(left: 30, top: 10, bottom: 10),
              child: Row(
                children: [
                  Text(
                      'A.',
                      style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                  const SizedBox(width: 10),
                  Text('Assam', style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5, top: 20, bottom: 0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: appColorYellow),
                borderRadius: BorderRadius.circular(77)
              ),
              padding: const EdgeInsets.only(left: 30, top: 10, bottom: 10),
              child: Row(
                children: [
                  Text(
                      'B.',
                      style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                  const SizedBox(width: 10),
                  Text('Bihar', style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5, top: 20, bottom: 0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: appColorYellow),
                borderRadius: BorderRadius.circular(77)
              ),
              padding: const EdgeInsets.only(left: 30, top: 10, bottom: 10),
              child: Row(
                children: [
                  Text(
                      'C.',
                      style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                  const SizedBox(width: 10),
                  Text('Chattisgarh', style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5, top: 20, bottom: 0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: appColorYellow),
                borderRadius: BorderRadius.circular(77)
              ),
              padding: const EdgeInsets.only(left: 30, top: 10, bottom: 10),
              child: Row(
                children: [
                  Text(
                      'D.',
                      style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                  const SizedBox(width: 10),
                  Text('Daman and Diu', style: setTextStyle(18, FontWeight.w600, appColorYellow)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: yellowRoundedButton((){}, 'Save'),
          )
        ],
      ),
    );
  }
}
