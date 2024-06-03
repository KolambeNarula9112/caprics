import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:easy_docs_viewer/easy_docs_viewer.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class ViewContent extends StatefulWidget {
  final DashboardContentModel content;

   const ViewContent({
     super.key,
     required this.content,
   });

  @override
  State<ViewContent> createState() => _ViewContentState();
}

class _ViewContentState extends State<ViewContent> {

  late DashboardContentModel content;

  @override
  void initState() {
    super.initState();
    content = widget.content;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, content.title, back: true),
      body: SafeArea(
          child: content.documentType != 'Image' ?
          (
              content.documentType == 'Pdf'?
              SfPdfViewer.network((content.document?.fileName ?? '').contains('s3')? (content.document?.fileName ?? ''): Constants.capricsUploadsAPI + (content.document?.fileName ?? '')):
              EasyDocsViewer(
                url: (content.document?.fileName ?? '').contains('s3')? (content.document?.fileName ?? ''): Constants.capricsUploadsAPI + (content.document?.fileName ?? ''),
              )
          ):
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.only(top: 150),
            child: Image.network(
                Constants.capricsUploadsAPI + (content.document?.fileName ?? ''),
              fit: BoxFit.fill,
            ),
          ),

      )
    );
  }
}
