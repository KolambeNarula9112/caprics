import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class MultiformStep3Widget extends StatefulWidget {
  const MultiformStep3Widget({super.key});

  @override
  State<MultiformStep3Widget> createState() => _MultiformStep3WidgetState();
}

class _MultiformStep3WidgetState extends State<MultiformStep3Widget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: appColorYellow),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: appColorYellow)
                        ),
                      ),
                    ),
                    Icon(Icons.check_circle, color: appColorYellow),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: appColorYellow)
                        ),
                      ),
                    ),
                    Icon(Icons.check_circle, color: appColorYellow),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey)
                        ),
                      ),
                    ),
                    const Icon(Icons.radio_button_checked, color: Colors.grey,)
                  ],
                ),
              ),
              Row(
                children: [
                  Text('Step 1', style: setTextStyle(14, FontWeight.w400),),
                  const Expanded(child: SizedBox()),
                  Text('Step 2', style: setTextStyle(14, FontWeight.w400),),
                  const Expanded(child: SizedBox()),
                  Text('Step 3', style: setTextStyle(14, FontWeight.w400),),
                  const Expanded(child: SizedBox()),
                  Text('Step 4', style: setTextStyle(14, FontWeight.w400),),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
