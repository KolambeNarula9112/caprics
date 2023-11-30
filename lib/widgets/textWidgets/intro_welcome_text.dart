import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

introWelcomeText(context) {
  Column column = Column(
    children: [
      Text(
        'Welcome!',
        style: setTextStyle(30, FontWeight.w700),
      ),
      const SizedBox(height: 6,),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width/4),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(width: 2.5),
              borderRadius: BorderRadius.circular(100000)
          ),
        ),
      )
    ],
  );
  return column;
}
