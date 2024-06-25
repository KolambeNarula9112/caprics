import 'dart:convert';
import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/get_file_icon.dart';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/screens/digitalLibrary/view_content.dart';
import 'package:caprics/screens/view_image_in_fullscreen.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:chewie/chewie.dart';
import 'package:easy_docs_viewer/easy_docs_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_highlighter/flutter_highlighter.dart';
import 'package:flutter_highlighter/themes/github.dart';
import 'package:html/parser.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:video_player/video_player.dart';
import 'package:vocsy_epub_viewer/epub_viewer.dart';

class DownloadedLessonPlan extends StatefulWidget {
  final List<DownloadPageModel> page;
  const DownloadedLessonPlan({super.key, required this.page});

  @override
  State<DownloadedLessonPlan> createState() => _DownloadedLessonPlanState();
}

class _DownloadedLessonPlanState extends State<DownloadedLessonPlan> {

  List<DomainModel> allDomain = [];
  List<TaxanomyModel> allTaxanomy = [];

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.getString(Constants.domainKey) != null) {
      String domain = sharedPreferences.getString(Constants.domainKey) as String;
      // debugPrint('domain!@# $domain');
      allDomain = List.from(jsonDecode(domain)).map((e) => DomainModel.fromJson(e)).toList();
      if(mounted) {
        setState(() {});
      }
    }
    if(sharedPreferences.getString(Constants.taxanomyKey) != null) {
      String taxanomy = sharedPreferences.getString(Constants.taxanomyKey) as String;
      allTaxanomy = List.from(jsonDecode(taxanomy)).map((e) => TaxanomyModel.fromJson(e)).toList();
      if(mounted) {
        setState(() {});
      }
    }
  }

  getTable(DownloadPageModel page) {
    List table = page.content!.table;
    return Table(
      border: TableBorder.all(),
      children: [
        for(int i=0; i<table.length; i++)
          TableRow(
            decoration: BoxDecoration(
              color: i==0? appColorYellow: Colors.transparent
            ),
            children: [
              for(int j=0; j<table[i].length; j++)
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    table[i][j],
                    style: setTextStyle(i==0? 14: 12, i==0? FontWeight.bold: FontWeight.normal),
                  ),
                )
            ]
          )
      ],
    );
  }

  getDomain(DownloadPageModel page) {
    DomainModel? dom;

    for(var domain in allDomain) {
      if(domain.id == page.content?.domainId) {
        dom = domain;
      }
    }
    if(dom != null){
      return Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: getColorFromHexString(dom.colorCode),
                image: DecorationImage(
                    image: FileImage(File(dom.fileName.replaceAll('%20', ' '))),
                    fit: BoxFit.fitHeight)
            ),
            padding: const EdgeInsets.all(5),
          ),
          const SizedBox(width: 8),
          Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/domain_underline_black.png'),
                  alignment: AlignmentDirectional.bottomCenter,
                  fit: BoxFit.fitWidth,
                ),
              ),
              child: Text(
                  dom.name,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                      fontFamily: 'Poppins',
                      height: 2.2
                  )
              )
          ),
        ],
      );
    } else{
      return getCircularProgressIndicator();
    }
  }

  getParagraph(DownloadPageModel page) {
    TaxanomyModel? tax;
    for(var taxanomy in allTaxanomy) {
      if(taxanomy.id == page.content?.taxonomyId) {
        tax = taxanomy;
      }
    }

    Widget contentWidget = Text(page.type!);

    switch(page.type!) {
      case 'html':
        contentWidget = HtmlWidget(
          parse(
            page.content?.html!
          ).outerHtml,
          textStyle: const TextStyle(
            fontFamily: 'Poppins'
          ),
        );
        break;
      case 'paragraph':
        contentWidget = Text(
          page.content?.textContent ?? '',
          style: setTextStyle(12, FontWeight.w400),
          softWrap: true,
          textAlign: TextAlign.justify,
        );
        break;
      case 'table':
        contentWidget = getTable(page);
        break;
      case 'quote':
        contentWidget = Text(
          '\'${page.content?.textContent}\'',
          style: setTextStyle(12, FontWeight.w600).copyWith(fontStyle: FontStyle.italic),
          softWrap: true, textAlign: TextAlign.justify,
        );
        break;
      case 'code':
        contentWidget = HighlightView(
          page.content?.code ?? '',
          language: 'js',
          theme: githubTheme,
          padding: const EdgeInsets.all(12),
          textStyle: const TextStyle(
            fontFamily: 'My awesome monospace font',
            fontSize: 16,
          ),
        );
        break;
      case 'images':
        if (page.content!.images.isEmpty) {
          contentWidget = const Text('Empty images');
        } else {
          contentWidget = Wrap(
            spacing: 8,
            runSpacing: 10,
            children: [
              for(int i=0; i<(page.content?.images ?? []).length; i++)
                Column(
                  children: [
                    CircleAvatar(
                      radius: 33,
                      backgroundColor: Colors.grey,
                      backgroundImage: FileImage(
                          File(page.content!.images[i].replaceAll('%20', ' '))
                      ),
                    ),
                    if((page.content?.captions ?? []).isNotEmpty)
                      Text(page.content!.captions[i], style: setTextStyle(15, FontWeight.w500), textAlign: TextAlign.center)
                  ],
                )
            ],
          );
        }
        break;
      case "image":
        contentWidget = Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                nextScreen(context, ViewImageInFullScreen(filePath: page.content!.image!, source: 'local'));
              },
              child: Align(
                alignment: Alignment.center,
                child: page.content != null?
                page.content?.image == null?
                const Text('Image not found'):
                Image.file(
                  File(page.content!.image!.replaceAll('%20', ' ')),
                  fit: BoxFit.fill,
                  height: 150,
                ):
                const SizedBox.shrink(),
              ),
            ),
            if((page.content?.caption ?? '').isNotEmpty)
              const SizedBox(height: 20),
            page.content != null?
            Text(
              page.content?.caption ?? '',
              style: setTextStyle(15, FontWeight.w500),
            ):
            const SizedBox.shrink()
          ],
        );
        break;
      case 'mindmap':
        break;
      case 'audio':
        break;
      case 'video':
        if(page.content != null) {
          if(page.content?.file != 'false') {
            contentWidget = SizedBox(
              height: 200,
              // width: 200,
              child: Chewie(
                controller: ChewieController(
                    autoInitialize: true,
                    allowedScreenSleep: false,
                    zoomAndPan: false,
                    customControls: const CupertinoControls(
                      backgroundColor: Colors.transparent,
                      iconColor: Colors.white,
                    ),
                    videoPlayerController: VideoPlayerController.file(File(page.content!.file!.replaceAll('%20', ' '))),
                    aspectRatio: 16/9
                ),
              ),
            );
          }
        } else if (page.contentId != null) {
          if(page.contentId != 'false'){
            contentWidget = SizedBox(
              height: 200,
              // width: 200,
              child: Chewie(
                controller: ChewieController(
                  autoInitialize: true,
                  allowedScreenSleep: false,
                  zoomAndPan: false,
                  aspectRatio: 16/9,
                  customControls: const CupertinoControls(
                    backgroundColor: Colors.transparent,
                    iconColor: Colors.white,
                  ),
                  videoPlayerController: VideoPlayerController.file(File(page.contentId!.replaceAll('%20', ' '))),
                ),
              ),
            );
          }
        }
        break;
      case 'link':
        contentWidget = GestureDetector(
          onTap: () {},
          child: Text(
              (page.content?.file ?? '').replaceAll('%20', ' '),
              style: setTextStyle(16, FontWeight.normal).copyWith(
                decoration: TextDecoration.underline,
                color: appColorBlue
              ),
          ),
        );
        break;
      case 'orderedlist':
        List list = page.content!.list;
        contentWidget = Column(
          children: [
            for (int m = 0; m < list.length; m++)
              Row(
                children: [
                  Text(
                    "${m + 1}. ",
                    // style: const TextStyle(
                    //     fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Flexible(child: Text(list[m]))
                ],
              )
          ],
        );
        break;
      case 'unorderedlist':
        List list = page.content!.list;
        contentWidget = Column(
          children: [
            for (int m = 0; m < list.length; m++)
              Row(
                children: [
                  const Text(
                    "\u2022 ",
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Flexible(child: Text(list[m]))
                ],
              )
          ],
        );
        break;
      case 'file':
        String fileName = page.content!.file!;
        if(fileName != 'false') {
          contentWidget = InkWell(
            onTap: () {
              if(fileName.contains('.epub')) {
                VocsyEpub.setConfig(
                  themeColor: Theme.of(context).primaryColor,
                  identifier: "book",
                  scrollDirection: EpubScrollDirection.ALLDIRECTIONS,
                  allowSharing: true,
                  enableTts: true,
                  nightMode: false,
                );
                // get current locator
                VocsyEpub.locatorStream.listen((locator) {
                  print('LOCATOR: $locator');
                });
                VocsyEpub.open(
                  fileName.replaceAll('%20', ' '),
                );
              }
              else if (fileName.contains('.pdf')) {
                showModalBottomSheet(
                    context: context,
                    useSafeArea: true,
                    isScrollControlled: true,
                    builder: (context) => SizedBox(
                        width: double.maxFinite,
                        child: SfPdfViewer.file(File(fileName))
                    )
                );
              }
              else if(fileName.contains('.ppt')) {
                // EasyDocsViewer()
              }

            },
            child: Row(
              children: [
                getFileIcon(fileName.split('.').last),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    fileName.split('/').last.replaceAll('%20', ' '),
                    // jsonDecode(page.content)['file'],
                    style: const TextStyle(decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
          );
        }
        break;
      case 'document':
        break;
      case 'ask a question':
        break;
      case 'tip':
        break;
      case 'todo':
        contentWidget = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (tax == null)? appColorYellow: getColorFromHexString(tax.colorCode)
              ),
              padding: const EdgeInsets.all(5),
              child: Icon(
                (page.type == "ask a question"?
                Icons.question_mark_rounded :
                (page.type == 'tip'? Icons.lightbulb: Icons.check_rounded)),
                size: 25, color: Colors.white,),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: HtmlWidget(
                parse(page.content?.textContent).outerHtml,
                textStyle: const TextStyle(
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ],
        );
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  offset: const Offset(1.0, 0),
                  blurRadius: 10,
                  spreadRadius: 1)
            ]
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Row(
                children: [
                  Flexible(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: tax == null? appColorYellow : getColorFromHexString(tax.colorCode),
                            width: 4,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                        child: contentWidget,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (tax != null)
              Positioned(
                top: -15,
                right: 0,
                child: Stack(
                  alignment: Alignment.centerRight,
                  clipBehavior: Clip.none,
                  children: [
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: getColorFromHexString(tax.colorCode),
                              shape: BoxShape.circle),
                          padding: const EdgeInsets.all(6),
                          child: tax.fileName.contains('svg') ?
                          ImageIcon(
                            FileImage(
                                File(tax.fileName.replaceAll('%20', ' '))
                            ),
                            size: 22,
                          ) :
                          Image.file(
                            File(tax.fileName.replaceAll('%20', ' ')),
                            height: 22,
                            width: 22,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: getColorFromHexString(tax.colorCode),
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(6))),
                          alignment: AlignmentDirectional.centerEnd,
                          padding: const EdgeInsets.all(4),
                          child: Text(
                            tax.name,
                            style: setTextStyle(
                                11.5, FontWeight.w400, Colors.white),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color: getColorFromHexString(tax.colorCode),
                          borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(6))),
                      alignment: AlignmentDirectional.centerEnd,
                      padding: const EdgeInsets.only(
                          top: 4, bottom: 4, right: 4, left: 9),
                      child: Text(
                        tax.name,
                        style:
                        setTextStyle(11.5, FontWeight.w400, Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );

  }

  Widget getPageWidget(DownloadPageModel page) {
    switch (page.type) {
      case "domain":
        return getDomain(page);
      case "table":
      case "html":
      case "paragraph":
      case "quote":
      case "code":
      case "image":
      case "images":
      case "mindmap":
      case "audio":
      case "video":
      case "orderedlist":
      case "unorderedlist":
      case "link":
      case "file":
      case "document":
      case "ask a question":
      case "todo":
      case "tip":
        return getParagraph(page);
      case "heading1":
        return Text(
          page.content?.text ?? '',
          style: setTextStyle(18, FontWeight.bold),
        );

      case "heading2":
        return Text(
            page.content?.text ?? '',
            style: setTextStyle(16, FontWeight.w800)
        );

      case "heading3":
        return Text(
          page.content?.text ?? '',
          style: setTextStyle(14, FontWeight.w600),
        );
      case "divider":
        return const Divider();
    }
    return Text(page.type ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < widget.page.length; i++)
              Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  getPageWidget(widget.page[i])
                ],
              ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
