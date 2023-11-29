import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

bottomSheetsButton(context, text, onTap) {
  return Align(
    alignment: AlignmentDirectional.center,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
          minimumSize: Size(MediaQuery.of(context).size.width*0.6, 50),
          backgroundColor: appColorYellow
      ),
      onPressed: onTap,
      child: Text(text, style: setTextStyle(19, FontWeight.w600),),
    ),
  );
}