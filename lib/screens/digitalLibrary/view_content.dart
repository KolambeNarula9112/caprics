import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:document_viewer/document_viewer.dart';
import 'package:easy_docs_viewer/easy_docs_viewer.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

class ViewContent extends StatefulWidget {
  final DashboardContentModel? content;
  final bool allowDownload, downloaded;
  final String fileName;

   const ViewContent({
     super.key,
     this.fileName = '',
     this.allowDownload = false,
     this.downloaded = false,
     this.content,
   });

  @override
  State<ViewContent> createState() => _ViewContentState();
}

class _ViewContentState extends State<ViewContent> {

  String contentLink = '';

  @override
  void initState() {
    super.initState();
    if(widget.content != null) {
      if(widget.content?.document != null) {
        if((widget.content!.document!.fileName ?? '').isNotEmpty) {
          contentLink =  widget.content!.document?.fileName ?? '';
        }
      } else {
        contentLink = widget.content!.contentUrl!;
      }
      debugPrint('inside init of view content $contentLink');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, widget.content?.title ?? '' , back: true),
      body: SafeArea(
          child: widget.downloaded?
          ((widget.content?.contentUrl != null && (widget.content?.contentUrl ?? '').isNotEmpty)?
          DocumentViewer(filePath: widget.content!.contentUrl!):
          DocumentViewer(filePath: widget.content!.document!.fileName!))    :
          Stack(
            children: [
              if(widget.content != null)
                widget.content!.documentType != 'Image' ?
                (
                    widget.content!.documentType == 'Pdf'?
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
                )
              else
                (widget.fileName.endsWith('.png') || widget.fileName.contains('jpeg') || widget.fileName.contains('svg'))?
                Container(
                  width: double.maxFinite,
                  padding: const EdgeInsets.only(top: 150),
                  child: Image.network(
                    (widget.fileName.contains('s3')? widget.fileName: (Constants.capricsUploadsAPI + widget.fileName)),
                    fit: BoxFit.fill,
                  ),
                ):
                (
                widget.fileName.endsWith('.pdf')?
                SfPdfViewer.network(widget.fileName.contains('s3')? widget.fileName: (Constants.capricsUploadsAPI + widget.fileName)):
                EasyDocsViewer(
                  url: (widget.fileName.contains('s3')? widget.fileName: (Constants.capricsUploadsAPI + widget.fileName)),
                )),

              if(widget.allowDownload)
                Positioned(
                    right: 20,
                    bottom: 30,
                    child: GestureDetector(
                      onTap: () {
                        launchUrl(
                            Uri.parse(contentLink.contains('s3')? contentLink: (Constants.capricsUploadsAPI + contentLink)),
                            mode: LaunchMode.externalApplication);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: appColorYellow,
                            shape: BoxShape.circle
                        ),
                        padding: const EdgeInsets.all(10),
                        child: const Icon(Icons.download),
                      ),
                    )
                ),
            ],
          )


      )
    );
  }
}
