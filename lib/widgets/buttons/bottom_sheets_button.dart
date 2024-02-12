import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

Widget bottomSheetsButton(context, text, onTap, {tapped = false}) {
  return Align(
    alignment: AlignmentDirectional.center,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
          minimumSize: Size(MediaQuery.of(context).size.width*0.6, 50),
          backgroundColor: appColorYellow
      ),
      onPressed: onTap,
      child: !tapped?
      Text(text, style: setTextStyle(19, FontWeight.w600),):
      getCircularProgressIndicator(width: 3, color: Colors.white),
    ),
  );
}