import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

yellowRoundedButton(onTap, text, [buttonPadding = 0]) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: buttonPadding.toDouble()),
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
          backgroundColor: appColorYellow,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50000))
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: Text(
          text,
          style: setTextStyle(20.0, FontWeight.w600),
        ),
      ),
    ),
  );
}