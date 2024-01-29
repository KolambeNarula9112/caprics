import 'package:flutter/material.dart';
const Color color = Color.fromRGBO(255, 195, 39, 1);
containerBoader(context,{fontColor = color}){
  return const BoxDecoration(
  borderRadius: BorderRadius.all(Radius.circular(50)),
  color: color
  );
}