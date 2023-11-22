import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class LearningLabScreen extends StatefulWidget {
  const LearningLabScreen({super.key});

  @override
  State<LearningLabScreen> createState() => _LearningLabScreenState();
}

class _LearningLabScreenState extends State<LearningLabScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 206,),
              Center(
                child: RichText(
                  text: TextSpan(
                      text: 'Welcome to\n',
                      style: setTextStyle(25, FontWeight.w400, appColorBlack.withOpacity(0.5)),
                      children:[
                        TextSpan(
                          text: 'Learning Lab',
                          style: setTextStyle(50, FontWeight.w600, appColorBlack.withOpacity(0.5)),
                        )
                      ]
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
