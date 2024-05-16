import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';

class Answer extends StatefulWidget {
  const Answer({super.key});

  @override
  State<Answer> createState() => _AnswerState();
}

class _AnswerState extends State<Answer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Answer'),
      body: SafeArea(
          child: Column(
            children: [

            ],
          )
      ),
    );
  }
}
