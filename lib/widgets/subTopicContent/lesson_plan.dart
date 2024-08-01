import 'dart:convert';
import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/download_file.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/get_file_icon.dart';
import 'package:caprics/helperFunctions/offlineSync/course/download_course_data.dart';
import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/screens/digitalLibrary/view_content.dart';
import 'package:caprics/screens/in_app_web_view.dart';
import 'package:caprics/screens/view_image_in_fullscreen.dart';
import 'package:caprics/widgets/mediaPlayers/audio_player_view.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/mediaPlayers/pod_video_player.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_highlighter/flutter_highlighter.dart';
import 'package:flutter_highlighter/themes/github.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:pod_player/pod_player.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/services/nurtureLab/get_grades.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/create_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/delete_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/get_staff_progress.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:video_player/video_player.dart';
import 'package:vimeo_player_flutter/vimeo_player_flutter.dart';
import 'package:vocsy_epub_viewer/epub_viewer.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class LessonPlan extends StatefulWidget {
  String subtopicId;
  CourseModel? course;
  List<PageModel> page;
  bool viewOnly;
  Function getStaffProgressByCourseCallback;
  LessonPlan({
    this.course,
    required this.subtopicId,
    required this.page,
    required this.viewOnly,
    required this.getStaffProgressByCourseCallback,
    super.key
  });

  @override
  State<LessonPlan> createState() => _LessonPlanState();
}

class _LessonPlanState extends State<LessonPlan> {
  List<DomainModel> allDomains = [];
  List<TaxanomyModel> allTaxanomy = [];
  Map<String, DashboardContentModel> gotContents = {};
  bool domainFetched = false, taxanomyFetched = false, gradesFetched = false;
  List<Map<GradeModel, CompleteStatus>> gradesList = [];
  int complete = 0, skip =0;
  TextEditingController reasonController = TextEditingController();

  @override
  void initState() {
    super.initState();
    debugPrint("SUBTOPIC ID : ${widget.course?.isPrePrimary ?? false}");
    getDomains().then((data) {
      allDomains = data;
      domainFetched = true;
      if(mounted){
        setState(() {});
      }
    });
    getTaxanomies().then((data) {
      allTaxanomy = data;
      taxanomyFetched = true;
      if(mounted){
        setState(() {});
      }
    });
    getContents();
    getGradesAndProgress();
  }

  Future<bool> updateProgressAccess(sectionId) async{
    for(var ele in Constants.sections) {
      if(ele.keys.first == widget.course?.bundleId && ele.values.first.sectionId?.id == sectionId) {
        return ele.values.first.updateProgress ?? false;
      }
    }
    return false;
  }

  getGradesAndProgress() async {
    await getGrades().then((value) async {
      // gradesList = value;
      gradesList = [];
      await getStaffProgress().then((val) async{
        // print("staff progress $val ");
        // print("subtopic ${widget.subtopicId} ");

        for (int j = 0; j < value.length; j++) {
          bool updateProgressAccessStatus = false;
          await updateProgressAccess(value[j].id).then((value) {
            updateProgressAccessStatus = value;
          });
          if(!updateProgressAccessStatus) {
            continue;
          }
          Map<GradeModel, CompleteStatus> map = {
            value[j]: CompleteStatus.none
          };
          for (int i = 0; i < val.length; i++) {
            if (val[i]['subtopicId'] == widget.subtopicId &&
                val[i]['sectionId'] == value[j].id) {
              // print(val[i]);
              map[value[j]] = val[i]['completeStatus'] == 'skip'
                  ? CompleteStatus.skip
                  : CompleteStatus.complete;
              break;
            }
          }
          gradesList.add(map);
        }
      });
    });
    if(mounted) {
      setState(() { gradesFetched = true; });
    }
    debugPrint('here in get staff: $gradesList');
    getButtonsColor();
  }

  getButtonsColor() {
    complete = 0; skip =0;
    for(var grade in gradesList) {
      if(grade.values.first == CompleteStatus.complete){
        complete++;
      } else if(grade.values.first == CompleteStatus.skip){
        skip++;
      }
    }
    debugPrint('### in $complete // $skip');
  }

  getContents() async {
    for (int i = 0; i < widget.page.length; i++) {
      if (widget.page[i].contentId.isNotEmpty) {
        DashboardContentModel con = await getContent(widget.page[i].contentId);
        gotContents[widget.page[i].contentId] = con;
        if(mounted) {
          setState((){});
        }
      }
    }
  }

  Widget getTable(PageModel page) {
    List table = jsonDecode(page.content)['table'];
    return Table(
      border: TableBorder.all(),
      children: [
        for (int i = 0; i < table.length; i++)
          TableRow(
              decoration: BoxDecoration(
                color: i == 0 ? appColorYellow : Colors.transparent,
              ),
              children: [
                for (int j = 0; j < table[i].length; j++)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      table[i][j],
                      style: TextStyle(
                          fontSize: i == 0 ? 14 : 12,
                          fontWeight:
                          i == 0 ? FontWeight.bold : FontWeight.normal),
                    ),
                  )
              ])
      ],
    );
  }

  Widget getDomain(PageModel domain) {
    DomainModel? dom;
    for (int i = 0; i < allDomains.length; i++) {
      if (allDomains[i].id == jsonDecode(domain.content)['domainId']) {
        dom = allDomains[i];
      }
    }
    if (dom != null) {
      return Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: getColorFromHexString(dom.colorCode),
                image: DecorationImage(
                    image: NetworkImage(
                      dom.fileName.contains('s3')?
                      dom.fileName:
                      Constants.capricsUploadsAPI + dom.fileName
                    ),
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
    } else {
      getContents();
      return getCircularProgressIndicator();
    }
  }

  Widget getParagraph(PageModel page) {
    TaxanomyModel? tax;
    Map<String, dynamic>? map = jsonDecode(page.content);
    if (map != null && map.containsKey('taxonomyId')) {
      for (int i = 0; i < allTaxanomy.length; i++) {
        if (allTaxanomy[i].id == jsonDecode(page.content)['taxonomyId']) {
          tax = allTaxanomy[i];
        }
      }
    }

    Widget contentWidget = Text(page.type);

    switch (page.type) {
      case "html":
        {
          contentWidget = HtmlWidget(
            html_parser.parse(
                jsonDecode(page.content)['html']).outerHtml,
            textStyle: const TextStyle(
              fontFamily: 'Poppins'
            ),
            // HtmlUnescape().convert(jsonDecode(page.content)['html']),
          );
          break;
        }
      case "paragraph":
        {
          contentWidget = Text(
            jsonDecode(page.content)['textContent'],
            style: setTextStyle(12, FontWeight.w400),
            softWrap: true,
            textAlign: TextAlign.justify,
            // maxLines: 4,
          );
          break;
        }
      case "table":
        {
          contentWidget = getTable(page);
          break;
        }
      case "quote":
        {
          contentWidget = Text(
            "\"${jsonDecode(page.content)['textContent']}\"",
            style: setTextStyle(
              12,
              FontWeight.w600,
            ).copyWith(fontStyle: FontStyle.italic),
            softWrap: true,
            textAlign: TextAlign.justify,
            // maxLines: 4,
          );
          break;
        }
      case "code":
        {
          contentWidget = HighlightView(
            jsonDecode(page.content)['code'],
            language: 'js',
            theme: githubTheme,
            padding: const EdgeInsets.all(12),
            textStyle: const TextStyle(
              fontFamily: 'My awesome monospace font',
              fontSize: 16,
            ),
          );
          break;
        }
      case "images":
        {
          contentWidget = Wrap(
            spacing: 8,
            runSpacing: 10,
            children: [
              for(int i=0; i<jsonDecode(page.content)['image'].length; i++)
                Column(
                  children: [
                    CircleAvatar(
                      radius: 33,
                      backgroundColor: Colors.grey,
                      backgroundImage: NetworkImage(
                        jsonDecode(page.content)['image'][i].contains('s3')?
                        jsonDecode(page.content)['image'][i]:
                        Constants.capricsUploadsAPI + jsonDecode(page.content)['image'][i],
                      ),
                    ),
                    if(jsonDecode(page.content)['caption'] != null)
                      Text(jsonDecode(page.content)['caption'][i], style: setTextStyle(15, FontWeight.w500), textAlign: TextAlign.center)
                  ],
                )
            ],
          );
          break;
        }
      case "image":
        {
          if(page.contentId.isNotEmpty && gotContents[page.contentId] != null) {
            contentWidget = Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    nextScreen(context, ViewImageInFullScreen(filePath: gotContents[page.contentId]?.thumbnail?.fileName ?? '', source: 'network'));
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: gotContents[page.contentId]?.thumbnail != null?
                    Image.network(
                      (gotContents[page.contentId]?.thumbnail?.fileName ?? '').contains('s3')?
                      (gotContents[page.contentId]?.thumbnail?.fileName ?? ''):
                      Constants.capricsUploadsAPI + (gotContents[page.contentId]?.thumbnail?.fileName ?? ''),
                      fit: BoxFit.fill,
                      height: 150,
                    ):
                    const SizedBox.shrink(),
                  ),
                ),
                if((gotContents[page.contentId]?.description ?? '').isNotEmpty)
                  const SizedBox(height: 20),
                (gotContents[page.contentId]?.description ?? '').isNotEmpty?
                Text(
                  (gotContents[page.contentId]?.description ?? ''),
                  style: setTextStyle(15, FontWeight.w500),
                ):
                const SizedBox.shrink()
              ],
            );
          }
          else if (jsonDecode(page.content).isNotEmpty){
            contentWidget = Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    nextScreen(context, ViewImageInFullScreen(filePath: jsonDecode(page.content)['image'], source: 'network'));
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: jsonDecode(page.content) != null?
                    Image.network(
                      jsonDecode(page.content)['image'].contains('s3')?
                      jsonDecode(page.content)['image']:
                      Constants.capricsUploadsAPI + jsonDecode(page.content)['image'],
                      fit: BoxFit.fill,
                      height: 150,
                    ):
                    const SizedBox.shrink(),
                  ),
                ),
                if((jsonDecode(page.content)['caption'] ?? '').isNotEmpty)
                  const SizedBox(height: 20),
                jsonDecode(page.content) != null?
                Text(
                  jsonDecode(page.content)['caption'] ?? '',
                  style: setTextStyle(15, FontWeight.w500),
                ):
                const SizedBox.shrink()
              ],
            );
          }
          else {
            contentWidget = const SizedBox.shrink();
          }
          break;
        }
      case "mindmap":
        {
          debugPrint('page.content ${page.content}');
          if(jsonDecode(page.content)['text'] != null) {
            final controller = WebViewController()
              ..setJavaScriptMode(JavaScriptMode.unrestricted)
              ..loadRequest(Uri.parse(jsonDecode(page.content)['text']))
              ..setBackgroundColor(Colors.white);
            contentWidget = Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                    height: 220,
                    child: WebViewWidget(controller: controller)
                ),
                const SizedBox(height: 10),
                GestureDetector(
                    onTap: () {
                      nextScreen(context, InAppWebView(url: jsonDecode(page.content)['text']));
                    },
                    child: Text('View in full screen →', style: setTextStyle(14, FontWeight.w600),)),
              ],
            );
          }

          break;
        }
      case "audio":
        {
          contentWidget = InkWell(
            onTap: () async {
              // await player.setAudioSource(AudioSource.uri(Uri.parse(
              //     Constants.capricsUploadsAPI +
              //         jsonDecode(page.content)['file'])));
            },
            child: Align(
                alignment: Alignment.center,
                child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.7),
                        borderRadius: const BorderRadius.all(Radius.circular(16))),
                    child: Column(
                      children: [
                        ControlButtons(
                            sourceUrl: (page.contentId.isNotEmpty && gotContents[page.contentId] != null)?
                                ((gotContents[page.contentId]?.contentUrl ?? '').contains('s3')?
                                (gotContents[page.contentId]?.contentUrl ?? ''):
                                Constants.capricsUploadsAPI + (gotContents[page.contentId]?.contentUrl ?? '')
                                ):
                                ((gotContents[page.contentId]?.contentUrl ?? '').contains('s3')?
                                (gotContents[page.contentId]?.contentUrl ?? ''):
                                Constants.capricsUploadsAPI + (gotContents[page.contentId]?.contentUrl ?? '')
                                )
                        )
                      ],
                    ))),
          );
          break;
        }
      case "video":
        {
          if(page.contentId.isEmpty) {
            if(jsonDecode(page.content)['file'] != null) {
              var source = PodPlayerVideoSource.network;
              if(jsonDecode(page.content)['file'].toString().contains('vimeo')) {
                contentWidget = AspectRatio(
                  aspectRatio: 16/9,
                  child: VimeoPlayer(videoId: jsonDecode(page.content)['file'].toString().split('/').toList().last));
              } else if(jsonDecode(page.content)['file'].toString().contains('youtube') || jsonDecode(page.content)['file'].contains('youtu.be')) {
                source = PodPlayerVideoSource.youtube;
                if(source == PodPlayerVideoSource.youtube) {
                  final controller = YoutubePlayerController.fromVideoId(
                    videoId: jsonDecode(page.content)['file'].toString().split('/').last,
                    autoPlay: false,
                    params: const YoutubePlayerParams(showFullscreenButton: true),
                  );
                  contentWidget = YoutubePlayer(
                    controller: controller,
                    aspectRatio: 16 / 9,
                  );
                }
              }
              else {
                PodPlayerController podPlayerController = initializePodPlayer(
                    PodPlayerVideoSource.network,
                    jsonDecode(page.content)['file'],
                    false
                );
                contentWidget = PodVideoPlayerWidget(
                    podPlayerController: podPlayerController);
              }
            }
          }
          else {
            if(gotContents[page.contentId]?.videoType == 'Vimeo') {
              contentWidget = AspectRatio(
                  aspectRatio: 16/9,
                  child: VimeoPlayer(videoId: (gotContents[page.contentId]?.contentUrl ?? '').split('/').toList().last));
            }
            else if(gotContents[page.contentId]?.videoType == 'Youtube') {
              final controller = YoutubePlayerController.fromVideoId(
                videoId: (gotContents[page.contentId]?.contentUrl ?? '').toString().split('/').last,
                autoPlay: false,
                params: const YoutubePlayerParams(showFullscreenButton: true),
              );
              contentWidget = YoutubePlayer(
                controller: controller,
                aspectRatio: 16 / 9,
              );
            }
            else if(gotContents[page.contentId]?.videoType == 'Network'){
              contentWidget = PodVideoPlayerWidget(
                podPlayerController: initializePodPlayer(
                    PodPlayerVideoSource.network,
                    gotContents[page.contentId]?.contentUrl ?? '',
                    false),
              );
            }
            else {
              contentWidget = getCircularProgressIndicator();
            }

          }
          break;
        }
      case "orderedlist":
        {
          List list = jsonDecode(page.content)['list'];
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
        }
      case "unorderedlist":
        {
          List list = jsonDecode(page.content)['list'];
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
        }
      case "link":
        {
          contentWidget = InkWell(
            onTap: () {
              launchUrl(Uri.parse(jsonDecode(page.content)['linkText']));
            },
            child: Text(
              jsonDecode(page.content)['label'],
              style: const TextStyle(decoration: TextDecoration.underline),
            ),
          );
          break;
        }
      case "file":
        {
          var fileName = jsonDecode(page.content)['file'].toString();
          // var fileName = parts.sublist(1).join();
          contentWidget = InkWell(
            onTap: () async {
              switch(fileName.split('.').last.toLowerCase()) {
                case 'epub':
                  await getFile(fileName).then((value) async {
                    String downloadEpubPath = value;
                    try {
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
                        downloadEpubPath,
                      );
                    } catch (e) {
                      Exception(PathNotFoundException);
                    }
                  });

                  break;
                case 'pdf':
                case 'ppt':
                  nextScreen(context, ViewContent(allowDownload: true, fileName: fileName));
                  break;
                default:
                  launchUrl(Uri.parse(fileName),
                      mode: LaunchMode.externalApplication);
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
          break;
        }
      case "document":
        {
          if (page.contentId.isNotEmpty &&
              gotContents[page.contentId] != null) {
            contentWidget = InkWell(
              onTap: () {
                String contentLink = gotContents[page.contentId]?.contentUrl ?? '';
                if((gotContents[page.contentId]?.contentUrl ?? '').isEmpty) {
                  contentLink = gotContents[page.contentId]?.document?.fileName ?? '';
                }
                if(contentLink.isNotEmpty) {
                  if(gotContents[page.contentId]?.visibility == 'Public') {
                    nextScreen(context, ViewContent(content: gotContents[page.contentId]!, allowDownload: true));
                  } else {
                    nextScreen(context, ViewContent(content: gotContents[page.contentId]!, allowDownload: false));
                  }
                }
              },
              child: Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Opacity(
                          opacity: 0.7,
                          child: Image.network(
                            (gotContents[page.contentId]?.thumbnail?.fileName ?? '').contains('s3')?
                            (gotContents[page.contentId]?.thumbnail?.fileName ?? ''):
                            Constants.capricsUploadsAPI + (gotContents[page.contentId]?.thumbnail?.fileName ?? ''),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        getFileIcon((gotContents[page.contentId]?.thumbnail?.fileName ?? '').split('.').last),
                        const SizedBox(width: 8),
                        Text(
                          (gotContents[page.contentId]?.title ?? 'Title'),
                          style: const TextStyle(decoration: TextDecoration.underline),
                        ),
                      ],
                    ),
                    Text(
                      (gotContents[page.contentId]?.description ?? 'Description'),
                    ),
                  ],
                ),
              ),
            );
          }
          else {
            var fileName = jsonDecode(page.content)['file'].toString();
            List<String> fileNameParts = fileName.split('/').last.replaceAll("%20", " ").split("-");
            fileNameParts.removeAt(0);
            String originalFileName = fileNameParts.join();
            contentWidget = InkWell(
              onTap: () {
                // debugPrint('inApp view $fileName');
                nextScreen(context, ViewContent(allowDownload: true, fileName: fileName));

                // openPdfViewBottomSheet(fileName, download: true);

              },
              child: Row(
                children: [
                  getFileIcon(fileName.split('.').last),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      originalFileName,
                      // jsonDecode(page.content)['file'],
                      // style: const TextStyle(decoration: TextDecoration.underline),
                    ),
                  ),
                ],
              ),
            );
          }

          break;
        }
      case "ask a question":
      case "tip":
      case "todo":
        {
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
                  html_parser.parse(jsonDecode(page.content)['textContent']).outerHtml,
                    textStyle: const TextStyle(
                      fontFamily: 'Poppins',
                    ),
                ),
              ),
            ],
          );
          break;
        }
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
                            NetworkImage(
                                tax.fileName.contains('s3')?
                                tax.fileName:
                                Constants.capricsUploadsAPI + tax.fileName
                            ),
                            size: 22,
                          ) :
                          Image.network(
                            tax.fileName.contains('s3')?
                            tax.fileName:
                            Constants.capricsUploadsAPI + tax.fileName,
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

  openPdfViewBottomSheet(fileName, {download = false}){
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return Stack(
          children: [
            SfPdfViewer.network(fileName.contains('s3')? fileName: (Constants.capricsUploadsAPI + fileName)),
            if(download)
              Positioned(
                  right: 20,
                  bottom: 30,
                  child: GestureDetector(
                    onTap: () {
                      launchUrl(
                          Uri.parse(fileName.contains('s3')? fileName: (Constants.capricsUploadsAPI + fileName)),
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
        );
      },
    );
  }

  Widget getPageWidget(PageModel page) {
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
          jsonDecode(page.content)['text'],
          style: setTextStyle(18, FontWeight.bold),
        );

      case "heading2":
        return Text(
          jsonDecode(page.content)['text'],
          style: setTextStyle(16, FontWeight.w800)
        );

      case "heading3":
        return Text(
          jsonDecode(page.content)['text'],
          style: setTextStyle(14, FontWeight.w600),
        );
      case "divider":
        return const Divider();
    }
    return Text(page.type);
  }

  @override
  void didUpdateWidget(covariant LessonPlan oldWidget) {
    super.didUpdateWidget(oldWidget);
    getContents();
    getGradesAndProgress();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: gradesFetched?
      Container(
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
            if(!widget.viewOnly && !(widget.course?.isPrePrimary ?? false))
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        surfaceTintColor: Colors.white,
                        side: BorderSide(
                            color: (skip == 0)?
                            appColorYellow:
                            (skip == gradesList.length? Colors.red: Colors.orange)
                        ),
                      ),
                      onPressed: () async{
                        List filteredList = [];
                        for (int ind = 0; ind < gradesList.length; ind++) {
                          if (gradesList[ind].keys.first.gradeId ==
                              widget.course?.gradeId.id) {
                            filteredList.add([
                              gradesList[ind].keys.first.sectionName,
                              gradesList[ind][gradesList[ind].keys.first] ==
                                  CompleteStatus.skip,
                              gradesList[ind].keys.first.id,
                              getCompletionStatus(gradesList[ind][gradesList[ind].keys.first]),
                            ]);
                          }
                        }
                        // debugPrint('1. filteredList $filteredList');
                        if(filteredList.isNotEmpty) {
                          showSkipReasonBottomSheet(context, filteredList);
                        } else {
                          showSnackbar(context, 'You do not have access to update progress for this course!', duration: 1);
                        }
                      },
                      child: Text(
                        (skip == gradesList.length && skip !=0 )? 'Skipped': 'Skip',
                        style: setTextStyle(
                            15,
                            FontWeight.w600,
                            (skip == 0)?
                            appColorYellow:
                            (skip == gradesList.length? Colors.red: Colors.orange)
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: (complete == 0)?
                      appColorYellow:
                      (complete == gradesList.length? Colors.green: Colors.orange),
                    ),
                    onPressed: () {
                      List filteredList = [];
                      for (int ind = 0; ind < gradesList.length; ind++) {
                        if (gradesList[ind].keys.first.gradeId ==
                            widget.course?.gradeId.id) {
                          filteredList.add([
                            gradesList[ind].keys.first.sectionName,
                            gradesList[ind][gradesList[ind].keys.first] ==
                                CompleteStatus.complete,
                            gradesList[ind].keys.first.id,
                            getCompletionStatus(gradesList[ind][gradesList[ind].keys.first]),
                          ]);
                        }
                      }
                      // debugPrint('ffffilteredList $filteredList');
                      if(filteredList.isNotEmpty) {
                        showClassCompletionBottomSheet(context, filteredList);
                      } else {
                        showSnackbar(context, 'You do not have access to update progress for this course!', duration: 1);
                      }
                    },
                    child: Text(
                      (complete == 0)?
                      'Mark as complete':
                      (complete == gradesList.length? 'Completed' :'Completed Partially'),
                      // (complete != 0 && complete == gradesList.length)? :,
                      style: setTextStyle(
                          15, FontWeight.w600,
                          (complete != 0 && complete == gradesList.length)? Colors.white: Colors.black
                      ),
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 30),
          ],
        ),
      ):
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: CircularProgressIndicator(color: appColorYellow),
      ),
    );
  }

  showSkipReasonBottomSheet(context, List classes) {
    bool isSaving =false;
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => StatefulBuilder(
              builder: (context, setState) {
                return Padding(
                  padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                  child: SizedBox(
                    width: double.maxFinite,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          top: -35,
                          right: 15,
                          child: InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: const Icon(
                              Icons.close,
                              size: 35,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(35.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Why Do you want to Skip this course ?',
                                textAlign: TextAlign.center,
                                style: setTextStyle(18, FontWeight.w600),
                              ),
                              const SizedBox(height: 15),
                              TextFormField(
                                controller: reasonController,
                                decoration: bottomSheetTextInputDecoration.copyWith(
                                  hintText: 'Give reason here.',
                                  hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    for (int i = 0; i < classes.length; i++)
                                      Row(
                                        children: [
                                          Checkbox(
                                              value: classes[i][1],
                                              activeColor: appColorYellow,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(5),
                                              ),
                                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                              visualDensity: const VisualDensity(horizontal: -4.0),
                                              onChanged: (val) {
                                                setState(() {
                                                  classes[i][1] = val!;
                                                });
                                              },
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            classes[i][0],
                                            style:
                                                setTextStyle(17, FontWeight.w400),
                                          )
                                        ],
                                      )
                                  ],
                                ),
                              ),
                              const SizedBox(height: 35),
                              bottomSheetsButton(context, 'Save', () async {
                                setState(() {
                                  isSaving = true;
                                });
                                for (int i = 0; i < classes.length; i++) {
                                  if (classes[i][1]) {
                                    await deleteStaffProgress(classes[i][2], null,
                                        null, widget.subtopicId);
                                    await createStaffProgress(classes[i][2], null,
                                        null, widget.subtopicId, "skip", reason: reasonController.text);
                                  }
                                  else if(classes[i][3] != 2) {
                                    await deleteStaffProgress(classes[i][2], null,
                                        null, widget.subtopicId);
                                  }
                                }
                                getGradesAndProgress();
                                widget.getStaffProgressByCourseCallback();
                                setState(() {
                                  isSaving = false;
                                });
                                Navigator.of(context).pop();
                              }, tapped: isSaving),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            )
    ).whenComplete(() => reasonController.clear());
  }

  showClassCompletionBottomSheet(context, List classes) {
    bool isSaving =false;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return SizedBox(
            width: double.maxFinite,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -35,
                  right: 15,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.close,
                      size: 35,
                      color: Colors.white,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 10),
                          child: IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: SvgPicture.asset(
                              'assets/icons/backArrow.svg',
                              height: 18,
                            ),
                          ),
                        ),
                        Text(
                          'Classes Completed',
                          style: setTextStyle(20, FontWeight.w600),
                        ),
                      ],
                    ),
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (int i = 0; i < classes.length; i++)
                            Row(
                              children: [
                                Checkbox(
                                    value: classes[i][1],
                                    activeColor: appColorYellow,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: const VisualDensity(horizontal: -4.0),
                                    onChanged: (val) {
                                      setState(() {
                                        classes[i][1] = val!;
                                      });
                                    }),
                                const SizedBox(width: 10),
                                Text(
                                  classes[i][0],
                                  style: setTextStyle(17, FontWeight.w400),
                                )
                              ],
                            )
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    bottomSheetsButton(context, 'Save', () async {
                      // debugPrint('ffffilteredList $classes // ${widget.subtopicId}');
                      setState(() {
                        isSaving = true;
                      });
                      for (int i = 0; i < classes.length; i++) {
                        if (classes[i][1]) {
                          await deleteStaffProgress(
                              classes[i][2], null, null, widget.subtopicId);
                          await createStaffProgress(classes[i][2], null, null,
                              widget.subtopicId, "completed");
                        } else if(classes[i][3] != 1){
                          await deleteStaffProgress(classes[i][2], null,
                              null, widget.subtopicId);
                        }
                      }
                      getGradesAndProgress();
                      widget.getStaffProgressByCourseCallback();
                      setState(() {
                        isSaving = false;
                      });
                      Navigator.pop(context, classes);
                    }, tapped: isSaving),
                    const SizedBox(height: 20),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }

  getCompletionStatus(stat) {
    int status =0 ;
    switch(stat) {
      case CompleteStatus.none: status = 0;
      break;
      case CompleteStatus.skip: status = 1;
      break;
      case CompleteStatus.complete: status = 2;
    }
    return status;
  }

  @override
  void dispose() {
    super.dispose();
  }
}


