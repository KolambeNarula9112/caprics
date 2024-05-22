import 'package:caprics/screens/questionManagement/explanation.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/multiform_step3_widget.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class OneWordAnswer extends StatefulWidget {
  const OneWordAnswer({super.key});

  @override
  State<OneWordAnswer> createState() => _OneWordAnswerState();
}

class _OneWordAnswerState extends State<OneWordAnswer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Answer'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const MultiformStep3Widget(),
              TextFormField(
                decoration: textInputDecoration.copyWith(
                    hintText: 'Write your answer...',
                    hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey)
                ),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: yellowRoundedButton(() {
                  nextScreenPushWithoutAnimation(context, const Explanation());
                }, 'Next'),
              ),
              const SizedBox(height: 15,),
            ],
          ),
        ),
      ),
    );
  }
}
