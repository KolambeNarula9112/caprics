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
  String contentLink = '';

  @override
  void initState() {
    super.initState();
    if((widget.content.contentUrl ?? '').isNotEmpty) {
      contentLink = widget.content.contentUrl!;
    } else {
      contentLink =  widget.content.document?.fileName ?? '';
    }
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
              SfPdfViewer.network(contentLink.contains('s3')? contentLink: (Constants.capricsUploadsAPI + contentLink)):
              EasyDocsViewer(
                url: (contentLink.contains('s3')? contentLink: (Constants.capricsUploadsAPI + contentLink)),
              )
          ):
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.only(top: 150),
            child: Image.network(
              (contentLink.contains('s3')? contentLink: (Constants.capricsUploadsAPI + contentLink)),
              fit: BoxFit.fill,
            ),
          ),

      )
    );
  }
}
