import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

ButtonStyleData buttonStyleData = ButtonStyleData(
    decoration: BoxDecoration(
      border: Border.all(
          color: const Color.fromRGBO(26, 35, 47, 0.1),
          width: 1),
      borderRadius: BorderRadius.circular(10),
    ),
    padding: const EdgeInsets.only(right: 10)
);

BoxDecoration multiSelectDropdownStyle = BoxDecoration(
  border: Border.all(color: const Color.fromRGBO(26, 35, 47, 0.1), width: 1),
  borderRadius: BorderRadius.circular(10),
);