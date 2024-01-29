import 'package:flutter/material.dart';

setTextStyle(fontSize, fontWeight, [fontColor = Colors.black]) {
  TextStyle style = TextStyle(
    fontSize: fontSize.toDouble(),
    fontWeight: fontWeight,
    color: fontColor,
    fontFamily: 'Poppins'
  );
  return style;
}

var bottomSheetTextInputDecoration = InputDecoration(
  contentPadding: const EdgeInsets.all(10),
  errorStyle: const TextStyle(
      fontSize: 12,
      color: Color.fromRGBO(240, 41, 41, 1)
  ),
  focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
      borderRadius: BorderRadius.circular(25.0)
  ),
  errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
      borderRadius: BorderRadius.circular(25.0)

  ),
  focusedErrorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
      borderRadius: BorderRadius.circular(25.0)
  ),
  enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
      borderRadius: BorderRadius.circular(25.0)
  ),
  disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
      borderRadius: BorderRadius.circular(25.0)
  ),
);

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

var editInputDecoration = const InputDecoration(
  border: InputBorder.none,
  fillColor: Colors.grey,
  errorStyle: TextStyle(
      fontSize: 12,
      color: Color.fromRGBO(240, 41, 41, 1)
  ),
  contentPadding: EdgeInsets.all(15),
  isDense: true,
  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
  errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.red)),
);
