import 'package:caprics/screens/questionManagement/explanation.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/multiform_step3_widget.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class OneWordAnswer extends StatefulWidget {
  final Map<String, dynamic> formData;
  const OneWordAnswer({required this.formData, super.key});

  @override
  State<OneWordAnswer> createState() => _OneWordAnswerState();
}

class _OneWordAnswerState extends State<OneWordAnswer> {

  TextEditingController oneWordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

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
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: oneWordController,
                  decoration: textInputDecoration.copyWith(
                      hintText: 'Write your answer...',
                      hintStyle: setTextStyle(12, FontWeight.w500, Colors.grey)
                  ),
                  validator: (val) {
                    if(val!.isEmpty) {
                      return 'Please enter answer';
                    } else {
                      List words = val.split(" ");
                      if(words.length > 1) {
                        return 'Please enter one word only!';
                      }
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: yellowRoundedButton(() {
                  if(_formKey.currentState!.validate()) {
                    if(oneWordController.text.isNotEmpty) {
                      widget.formData.addAll({'responses': [{'answerText': oneWordController.text}]});
                    }
                    nextScreenPushWithoutAnimation(context, Explanation(formData: widget.formData));
                  }

                }, 'Next'),
              ),
              const SizedBox(height: 15,),
            ],
          ),
        ),
      ),
    );
  }

  addResponses() {

  }
}
