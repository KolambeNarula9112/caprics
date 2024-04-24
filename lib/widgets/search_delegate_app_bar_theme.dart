import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

ThemeData searchDelegateAppBarTheme = ThemeData(
  useMaterial3: true,
  textTheme: TextTheme(
    titleLarge: setTextStyle(15,FontWeight.w500),
  ),
  appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.white,
      systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark),
      titleSpacing: 0
  ),
  inputDecorationTheme: InputDecorationTheme(
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
    contentPadding: const EdgeInsets.only(left: 12,right: 12),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
    // Use this change the placeholder's text style
    hintStyle: setTextStyle(15,FontWeight.w500),
  ),
);