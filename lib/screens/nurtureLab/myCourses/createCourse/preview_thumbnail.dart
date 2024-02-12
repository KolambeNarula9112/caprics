import 'dart:io';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';

class PreviewThumbnail extends StatelessWidget {
  final File file;

  const PreviewThumbnail({required this.file, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Thumbnail'),
      body: SafeArea(
        child: Center(child: Image.file(File(file.path))),
      ),
    );
  }
}
