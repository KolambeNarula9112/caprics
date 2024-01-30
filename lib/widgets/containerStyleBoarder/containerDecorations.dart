import 'package:flutter/material.dart';
// const Color color = Color.fromRGBO(255, 195, 39, 1);
containerBoader(context,{fontColor = Colors.orange}){
  return  BoxDecoration(
  borderRadius: BorderRadius.all(Radius.circular(50)),
  color: fontColor
  );
}