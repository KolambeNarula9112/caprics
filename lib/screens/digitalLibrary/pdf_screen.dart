import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfScreen extends StatefulWidget {
  final String file;
  final bool isPDF;

   PdfScreen({
     super.key,
     required this.file,
     required this.isPDF,
   });

  @override
  State<PdfScreen> createState() => _PdfScreenState();
}

class _PdfScreenState extends State<PdfScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, widget.isPDF ? 'Pdf screens' : 'ImageView', back: true),
      body: widget.isPDF
          ?
      SfPdfViewer.network(
        widget.file,
      )
          :
          // Text(widget.file)
      Image.network(widget.file),
    );
  }
}
