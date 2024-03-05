import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

Widget yellowRoundedButton(onTap, text, {buttonPadding = 0, tapped = false}) {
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
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: !tapped?
        Text(
          text,
          style: setTextStyle(20.0, FontWeight.w600),
        ):
        getCircularProgressIndicator(width: 3, color: Colors.white),
      ),
    ),
  );
}