import 'dart:io';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';

class ViewImageInFullScreen extends StatelessWidget {
  final String filePath, source;

  const ViewImageInFullScreen({required this.filePath, required this.source, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, ''),
      body: Center(
          child: source == 'local'?
          Image.file(File(filePath)):
          (filePath.contains('s3')?
              Image.network(filePath):
          Image.network(Constants.capricsUploadsAPI + filePath)
          )

      ),
    );
  }
}
