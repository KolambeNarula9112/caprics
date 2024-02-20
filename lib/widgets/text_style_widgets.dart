import 'package:caprics/colors/colors.dart';
import 'package:flutter/material.dart';

TextStyle setTextStyle(fontSize, fontWeight, [fontColor = Colors.black]) {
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

var filterDropDownDecoration = InputDecoration(
  contentPadding: const EdgeInsets.all(10),
  errorStyle: const TextStyle(
      fontSize: 12,
      color: Color.fromRGBO(240, 41, 41, 1)
  ),
  focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  disabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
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


var searchTextInputDecoration = InputDecoration(
  contentPadding: const EdgeInsets.all(10),
  errorStyle: const TextStyle(
      fontSize: 12,
      color: Color.fromRGBO(240, 41, 41, 1)
  ),
  focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  errorBorder: OutlineInputBorder(
      borderSide:  BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
      borderRadius: BorderRadius.circular(50.0)
  ),
  disabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: appColorYellow, width: 1),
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
  errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
);
// var editInputDecorationwWithIcon = const InputDecoration(
//   border: InputBorder.none,
//   fillColor: Colors.grey,
//   errorStyle: TextStyle(
//       fontSize: 12,
//       color: Color.fromRGBO(240, 41, 41, 1)
//   ),
//   contentPadding: EdgeInsets.all(15),
//   isDense: true,
//   enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
//   focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
//   errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
// );


withIconInputDecoration(suffixIcon){
  return InputDecoration(
     // hintText: hintText,
      fillColor: appColorBlack,
      isDense: true,
      contentPadding: const EdgeInsets.all(15),
      enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
      focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
      errorBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.red)),
      labelStyle:  TextStyle(color: appColorBlack),
      suffixIcon: suffixIcon,
      suffixIconConstraints: const BoxConstraints(
          minHeight: 20,
          maxHeight: 30,
          minWidth: 42,
          maxWidth: 50));
}

textFieldTitle({title}){
  return  Positioned(
      top: -8,
      left: 15,
      child: Container(
          color: Colors.white,
          child: Text(title,style: setTextStyle(13, FontWeight.w500),))
  );
}
