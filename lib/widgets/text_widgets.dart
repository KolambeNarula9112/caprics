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

var textInputDecoration = InputDecoration(
  contentPadding: const EdgeInsets.all(10),
  errorStyle: const TextStyle(
      fontSize: 12,
      color: Color.fromRGBO(240, 41, 41, 1)
  ),
  focusedBorder: OutlineInputBorder(
    borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
    borderRadius: BorderRadius.circular(50.0)
  ),
  errorBorder: OutlineInputBorder(
    borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
    borderRadius: BorderRadius.circular(50.0)

  ),
  focusedErrorBorder: OutlineInputBorder(
    borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
    borderRadius: BorderRadius.circular(50.0)
  ),
  enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  disabledBorder: OutlineInputBorder(
    borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
    borderRadius: BorderRadius.circular(50.0)
  ),
);