import 'package:flutter/material.dart';

Widget getFileIcon(type) {
  switch(type) {
    case 'xlsx':
      return Image.asset(
        'assets/icons/excelIcon.png',
        width: 22,
      );
    case 'docx':
    case 'doc':
    case 'docm':
      return Image.asset(
        'assets/icons/docIcon.png',
        width: 22,
      );
    case 'ppt':
    case 'pptx':
      return Image.asset(
        'assets/icons/powerPointIcon.png',
        width: 22,
      );
    case 'pdf':
      return Image.asset(
        'assets/icons/pdfIcon.png',
        width: 22,
      );
    default:
      return const Icon(Icons.download_for_offline_rounded, size: 20);
  }
}