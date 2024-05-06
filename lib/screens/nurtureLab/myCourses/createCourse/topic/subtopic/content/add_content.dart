import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/delta_json_to_list.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/get_file_icon.dart';
import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/content/create_get_delete_content.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/content/reorder_content_priority_order.dart';
import 'package:caprics/widgets/mediaPlayers/audio_player_view.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/mediaPlayers/pod_video_player.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter_highlighter/flutter_highlighter.dart';
import 'package:flutter_highlighter/themes/github.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;
import 'dart:convert' as convert;
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vimeo_player_flutter/vimeo_player_flutter.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

class AddContent extends StatefulWidget {
  final String tabName, tabId, subTopicName, subtopicId;
  const AddContent(
      {super.key,
      required this.tabName,
      required this.tabId,
      required this.subTopicName,
      required this.subtopicId});

  @override
  State<AddContent> createState() => _AddContentState();
}

class _AddContentState extends State<AddContent> {
  List contents = [];
  List contentTypes = [
    'Heading 1',
    'Heading 2',
    'Heading 3',
    'Domain',
    'Paragraph',
    'Ask a question',
    'Todo',
    'Tip',
    'Quote',
    'Code',
    'Image',
    'Divider',
    'Audio',
    'Video',
    'Ordered List',
    'Unordered List',
    'Link',
    'File',
    'Table',
    'HTML',
    'PPT/PDF',
    'Flipbook',
    'AR/VR'
  ];
  List<DomainModel> allDomains = [];
  List<TaxanomyModel> allTaxanomy = [];
  DomainModel? selectedDomain;
  TaxanomyModel? selectedTaxonomy;
  File? file;
  String? proofTitle = 'select a file';
  List listTextControllers = [TextEditingController()];
  TextEditingController textEditingController = TextEditingController();
  TextEditingController linkTextEditingController = TextEditingController();
  // final QuillController quillController = QuillController.basic();
  bool saveClicked = false;

  @override
  void initState() {
    super.initState();
    getDomains().then((data) {
      allDomains = data;
      setState(() {});
    });
    getTaxanomies().then((data) {
      allTaxanomy = data;
      setState(() {});
    });
    getContents();
  }

  getContents() async {
    contents = [];
    await getContentsByTab(context, widget.tabId).then((value) async {
      if (value != 'failed') {
        for (int i = 0; i < value.length; i++) {
          contents.add(value[i]);
        }
        debugPrint('in init ${contents.length} // $contents');
      } else {
        popScreen(context);
        showSnackbar(context, 'Failed to fetch tab content!');
      }
      if (mounted) {
        setState(() {});
      }
    });
  }

  updateMyList(oldIndex, newIndex) {
    setState(() {
      if (oldIndex < newIndex) {
        newIndex--;
      }
      final item = contents.removeAt(oldIndex);
      contents.insert(newIndex, item);
    });
    reorderPriorityOrder();
  }

  reorderPriorityOrder() {
    // debugPrint('in here priority');
    List list = [];
    for (int i = 0; i < contents.length; i++) {
      list.add({'_id': contents[i]['_id'], 'priorityOrder': (i + 1)});
    }
    // debugPrint('##3 $contents');
    // debugPrint('##3 $list');
    var orderBody = {"coursePriority": list};
    reorderContentPriorityOrder(context, orderBody);
  }

  Future pickFile(type, setStateFunc) async {
    FileType fileType = FileType.any;
    if (type == 'Image') {
      fileType = FileType.image;
    } else if (type == 'Audio') {
      fileType = FileType.audio;
    } else if (type == 'Video') {
      fileType = FileType.video;
    }
    FilePickerResult? result =
        await FilePicker.platform.pickFiles(type: fileType);
    if (result == null) return;
    final imageTemp = File(result.files.single.path ?? "");
    List? path;
    file = imageTemp;
    path = file!.path.split('/');
    proofTitle = path[path.length - 1].toString();
    setStateFunc(() {});
  }

  deleteContent(contentId) {
    deleteContentById(contentId).then((val) async {
      if (val) {
        // debugPrint('in here: $val');
        await Future.delayed(const Duration(milliseconds: 1500));
        await getContents();
        reorderPriorityOrder();
      } else {
        showSnackbar(context, 'Please try deleting content again!');
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              automaticallyImplyLeading: false,
              floating: true,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.white,
              systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarColor: Colors.white,
                  statusBarIconBrightness: Brightness.dark),
              leading: Padding(
                padding: const EdgeInsets.all(0),
                child: IconButton(
                  onPressed: () {
                    if (Navigator.of(context).canPop()) {
                      Navigator.pop(context);
                    } else {
                      nextScreenReplacement(
                          context,
                          const LandingScreen(
                            landingIndex: 0,
                          ));
                    }
                  },
                  icon: SvgPicture.asset(
                    'assets/icons/backArrow.svg',
                    height: 18,
                  ),
                ),
              ),
              titleSpacing: 0,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Text(
                            '${widget.subTopicName} > ${widget.tabName}',
                            style: setTextStyle(19.0, FontWeight.w600),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                    ],
                  ),
                  Text(
                    'Add Content',
                    style: setTextStyle(12, FontWeight.w400),
                  )
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: contents.isEmpty
                    ? Text(
                        'No content is added yet!',
                        style: setTextStyle(18, FontWeight.w500),
                      )
                    : ReorderableListView(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        onReorderStart: (index) {
                          HapticFeedback.heavyImpact();
                        },
                        onReorder: (int oldIndex, int newIndex) {
                          updateMyList(oldIndex, newIndex);
                        },
                        children: contents.map((content) {
                          int index = contents.indexOf(content);
                          Widget contentWidget = const SizedBox.shrink();
                          switch (content['type']) {
                            case 'domain':
                              DomainModel? dom;
                              for (var domain in allDomains) {
                                if (domain.id ==
                                    content['content']['domainId']) {
                                  dom = domain;
                                  break;
                                }
                              }
                              if (dom != null) {
                                contentWidget = GestureDetector(
                                  key: ValueKey(index),
                                  onTap: () {
                                    selectedDomain = dom;
                                    debugPrint('domain id: ${content['_id']}');
                                    showWidgetDialogue('Domain',
                                        put: true, contentId: content['_id']);
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color:
                                                        getColorFromHexString(
                                                            dom.colorCode),
                                                    image: DecorationImage(
                                                        image: NetworkImage(
                                                            Constants
                                                                    .capricsUploadsAPI +
                                                                dom.fileName),
                                                        fit: BoxFit.fitHeight)),
                                                padding:
                                                    const EdgeInsets.all(5),
                                              ),
                                              const SizedBox(width: 8),
                                              Container(
                                                  decoration:
                                                      const BoxDecoration(
                                                    image: DecorationImage(
                                                      image: AssetImage(
                                                          'assets/images/domain_underline_black.png'),
                                                      alignment:
                                                          AlignmentDirectional
                                                              .bottomCenter,
                                                      fit: BoxFit.fitWidth,
                                                      // colorFilter: ColorFilter.mode(Colors.red, BlendMode.color)
                                                    ),
                                                  ),
                                                  child: Text(dom.name,
                                                      style: const TextStyle(
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: Colors.black,
                                                          fontFamily: 'Poppins',
                                                          height: 2.2))),
                                            ],
                                          ),
                                          Positioned(
                                              right: -4,
                                              top: -10,
                                              child: GestureDetector(
                                                onTap: () {
                                                  deleteContent(content['_id']);
                                                },
                                                child: Container(
                                                    decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Colors.white,
                                                        boxShadow: [
                                                          BoxShadow(
                                                              color: Colors.grey
                                                                  .withOpacity(
                                                                      0.3),
                                                              offset:
                                                                  const Offset(
                                                                      1.0, 0),
                                                              blurRadius: 10,
                                                              spreadRadius: 1)
                                                        ]),
                                                    padding:
                                                        const EdgeInsets.all(2),
                                                    child: const Icon(
                                                        Icons.delete,
                                                        color: Colors.red)),
                                              )),
                                        ],
                                      ),
                                      const SizedBox(height: 20)
                                    ],
                                  ),
                                );
                              } else {
                                contentWidget = Column(
                                  key: ValueKey(index),
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    getCircularProgressIndicator(),
                                    const SizedBox(height: 20)
                                  ],
                                );
                              }
                              break;
                            case "heading1":
                              contentWidget = GestureDetector(
                                key: ValueKey(index),
                                onTap: () {
                                  textEditingController = TextEditingController(
                                      text: content['content']['text']);
                                  showWidgetDialogue('Heading 1',
                                      put: true, contentId: content['_id']);
                                },
                                child: Column(
                                  key: ValueKey(index),
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              content['content']['text'],
                                              style: setTextStyle(
                                                  18, FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                        Positioned(
                                            right: -4,
                                            top: -10,
                                            child: GestureDetector(
                                              onTap: () {
                                                deleteContent(content['_id']);
                                              },
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: Colors.white,
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: Colors.grey
                                                                .withOpacity(
                                                                    0.3),
                                                            offset:
                                                                const Offset(
                                                                    1.0, 0),
                                                            blurRadius: 10,
                                                            spreadRadius: 1)
                                                      ]),
                                                  padding:
                                                      const EdgeInsets.all(2),
                                                  child: const Icon(
                                                      Icons.delete,
                                                      color: Colors.red)),
                                            )),
                                      ],
                                    ),
                                    const SizedBox(height: 20)
                                  ],
                                ),
                              );
                              break;
                            case "heading2":
                              contentWidget = GestureDetector(
                                key: ValueKey(index),
                                onTap: () {
                                  textEditingController = TextEditingController(
                                      text: content['content']['text']);
                                  showWidgetDialogue('Heading 2',
                                      put: true, contentId: content['_id']);
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              content['content']['text'],
                                              style: setTextStyle(
                                                  16, FontWeight.w800),
                                            ),
                                          ],
                                        ),
                                        Positioned(
                                            right: -4,
                                            top: -10,
                                            child: GestureDetector(
                                              onTap: () {
                                                deleteContent(content['_id']);
                                              },
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: Colors.white,
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: Colors.grey
                                                                .withOpacity(
                                                                    0.3),
                                                            offset:
                                                                const Offset(
                                                                    1.0, 0),
                                                            blurRadius: 10,
                                                            spreadRadius: 1)
                                                      ]),
                                                  padding:
                                                      const EdgeInsets.all(2),
                                                  child: const Icon(
                                                      Icons.delete,
                                                      color: Colors.red)),
                                            )),
                                      ],
                                    ),
                                    const SizedBox(height: 20)
                                  ],
                                ),
                              );
                              break;
                            case "heading3":
                              contentWidget = GestureDetector(
                                key: ValueKey(index),
                                onTap: () {
                                  textEditingController = TextEditingController(
                                      text: content['content']['text']);
                                  showWidgetDialogue('Heading 3',
                                      put: true, contentId: content['_id']);
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              content['content']['text'],
                                              style: setTextStyle(
                                                  14, FontWeight.w600),
                                            ),
                                          ],
                                        ),
                                        Positioned(
                                            right: -4,
                                            top: -10,
                                            child: GestureDetector(
                                              onTap: () {
                                                deleteContent(content['_id']);
                                              },
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: Colors.white,
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: Colors.grey
                                                                .withOpacity(
                                                                    0.3),
                                                            offset:
                                                                const Offset(
                                                                    1.0, 0),
                                                            blurRadius: 10,
                                                            spreadRadius: 1)
                                                      ]),
                                                  padding:
                                                      const EdgeInsets.all(2),
                                                  child: const Icon(
                                                      Icons.delete,
                                                      color: Colors.red)),
                                            )),
                                      ],
                                    ),
                                    const SizedBox(height: 20)
                                  ],
                                ),
                              );
                              break;
                            case 'divider':
                              contentWidget = GestureDetector(
                                key: ValueKey(index),
                                onTap: () {
                                  // showWidgetDialogue('Divider');
                                },
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    const Column(
                                      // key: ValueKey(index),
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Divider(),
                                        SizedBox(height: 20)
                                      ],
                                    ),
                                    Positioned(
                                        right: -4,
                                        top: -10,
                                        child: GestureDetector(
                                          onTap: () {
                                            deleteContent(content['_id']);
                                          },
                                          child: Container(
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.white,
                                                  boxShadow: [
                                                    BoxShadow(
                                                        color: Colors.grey
                                                            .withOpacity(0.3),
                                                        offset: const Offset(
                                                            1.0, 0),
                                                        blurRadius: 10,
                                                        spreadRadius: 1)
                                                  ]),
                                              padding: const EdgeInsets.all(2),
                                              child: const Icon(Icons.delete,
                                                  color: Colors.red)),
                                        )),
                                  ],
                                ),
                              );
                              break;
                            default:
                              TaxanomyModel? tax;
                              Map<String, dynamic>? map = content['content'];
                              if (map != null &&
                                  map.containsKey('taxonomyId')) {
                                for (var taxonomy in allTaxanomy) {
                                  if (taxonomy.id ==
                                      content['content']['taxonomyId']) {
                                    tax = taxonomy;
                                  }
                                }
                              }
                              Widget contentDataWidget = Text(content['type']);
                              switch (content['type']) {
                                case 'html':
                                  contentDataWidget = HtmlWidget(
                                    html_parser
                                        .parse(content['content']['html'])
                                        .outerHtml,
                                    textStyle:
                                        const TextStyle(fontFamily: 'Poppins'),
                                    // HtmlUnescape().convert(jsonDecode(page.content)['html']),
                                  );
                                  break;
                                case "paragraph":
                                  {
                                    contentDataWidget = HtmlWidget(
                                      html_parser
                                          .parse(
                                              content['content']['textContent'])
                                          .outerHtml,
                                      textStyle: const TextStyle(
                                          fontFamily: 'Poppins'),
                                      // HtmlUnescape().convert(jsonDecode(page.content)['html']),
                                    );
                                    break;
                                  }
                                case "quote":
                                  {
                                    contentDataWidget = Text(
                                      "\"${content['content']['textContent']}\"",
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
                                    contentDataWidget = SizedBox(
                                      width: double.maxFinite,
                                      child: HighlightView(
                                        content['content']['code'],
                                        language: 'js',
                                        theme: githubTheme,
                                        padding: const EdgeInsets.all(12),
                                        textStyle: const TextStyle(
                                          fontFamily:
                                              'My awesome monospace font',
                                          fontSize: 16,
                                        ),
                                      ),
                                    );
                                    break;
                                  }
                                case "image":
                                  {
                                    contentDataWidget = Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Align(
                                            alignment: Alignment.center,
                                            child: Image.network(
                                              Constants.capricsUploadsAPI +
                                                  content['content']['image'],
                                              fit: BoxFit.fill,
                                              height: 150,
                                            )),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        Text(
                                          content['content']['caption'] ?? '',
                                          style:
                                              setTextStyle(15, FontWeight.w500),
                                        )
                                      ],
                                    );
                                    break;
                                  }
                                case "audio":
                                  {
                                    contentDataWidget = Align(
                                        alignment: Alignment.center,
                                        child: Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                                color: Colors.grey
                                                    .withOpacity(0.7),
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(16))),
                                            child: Column(
                                              children: [
                                                ControlButtons(
                                                    sourceUrl: Constants
                                                            .capricsUploadsAPI +
                                                        content['content']
                                                            ['file'])
                                              ],
                                            )));
                                    break;
                                  }
                                case "video":
                                  {
                                    // debugPrint('### ${Constants.capricsUploadsAPI}${jsonDecode(page.content)['file']}');
                                    contentDataWidget = content['content']
                                                ['file']
                                            .toString()
                                            .contains('vimeo')
                                        ? SizedBox(
                                            height: 230,
                                            width: double.maxFinite,
                                            child: VimeoPlayer(
                                                videoId: content['content']
                                                        ['file']
                                                    .toString()
                                                    .split('/')
                                                    .toList()
                                                    .last))
                                        : PodVideoPlayerWidget(
                                            podPlayerController:
                                                initializePodPlayer(
                                                    content['content']['file']
                                                            .toString()
                                                            .contains('youtube')
                                                        ? PodPlayerVideoSource
                                                            .youtube
                                                        : PodPlayerVideoSource
                                                            .network,
                                                    content['content']['file'],
                                                    false),
                                          );
                                    break;
                                  }
                                case "orderedlist":
                                case "unorderedlist":
                                  {
                                    List list = content['content']['list'];
                                    contentDataWidget = Column(
                                      children: [
                                        for (int m = 0; m < list.length; m++)
                                          Row(
                                            children: [
                                              Text(
                                                content['type'] == 'orderedlist'
                                                    ? "${m + 1}."
                                                    : "\u2022",
                                                style: setTextStyle(
                                                    15, FontWeight.w600),
                                              ),
                                              const SizedBox(width: 5),
                                              Flexible(
                                                  child: Text(
                                                list[m],
                                                style: setTextStyle(
                                                    15, FontWeight.w500),
                                              ))
                                            ],
                                          )
                                      ],
                                    );
                                    break;
                                  }
                                case "link":
                                  {
                                    contentDataWidget = Text(
                                      content['content']['label'],
                                      style: setTextStyle(15, FontWeight.w500)
                                          .copyWith(
                                        decoration: TextDecoration.underline,
                                      ),
                                    );
                                    break;
                                  }
                                case "file":
                                  {
                                    List parts = content['content']['file']
                                        .toString()
                                        .split('-');
                                    var fileName = parts.sublist(1).join();
                                    contentDataWidget = Row(
                                      children: [
                                        getFileIcon(fileName.split('.').last),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Text(
                                            fileName,
                                            // jsonDecode(page.content)['file'],
                                            style: const TextStyle(
                                                decoration:
                                                    TextDecoration.underline),
                                          ),
                                        ),
                                      ],
                                    );
                                    break;
                                  }
                                case "ask a question":
                                case "tip":
                                case "todo":
                                  {
                                    contentDataWidget = Row(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: (tax == null)
                                                  ? appColorYellow
                                                  : getColorFromHexString(
                                                      tax.colorCode)),
                                          padding: const EdgeInsets.all(5),
                                          child: Icon(
                                            (content['type'] == "ask a question"
                                                ? Icons.question_mark_rounded
                                                : (content['type'] == 'tip'
                                                    ? Icons.lightbulb
                                                    : Icons.check_rounded)),
                                            size: 25,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Flexible(
                                          child: HtmlWidget(
                                            html_parser
                                                .parse(content['content']
                                                    ['textContent'])
                                                .outerHtml,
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
                              contentWidget = GestureDetector(
                                key: ValueKey(index),
                                onTap: () {
                                  selectedTaxonomy = tax;
                                  switch (content['type']) {
                                    case 'html':
                                      showWidgetDialogue('HTML',
                                          put: true, contentId: content['_id']);
                                      break;
                                    case 'paragraph':
                                      showWidgetDialogue('Paragraph',
                                          put: true, contentId: content['_id']);
                                      break;
                                    case 'quote':
                                      textEditingController =
                                          TextEditingController(
                                              text: content['content']
                                                  ['textContent']);
                                      showWidgetDialogue('Quote',
                                          put: true, contentId: content['_id']);
                                      break;
                                    case 'code':
                                      textEditingController =
                                          TextEditingController(
                                              text: content['content']['code']);
                                      showWidgetDialogue('Code',
                                          put: true, contentId: content['_id']);
                                      break;
                                    case 'image':
                                    case 'video':
                                    case 'audio':
                                      textEditingController =
                                          TextEditingController(
                                              text: content['content']
                                                  ['caption']);
                                      showWidgetDialogue(
                                          content['type'] == 'image'
                                              ? 'Image'
                                              : (content['type'] == 'video'
                                                  ? 'Video'
                                                  : 'Audio'),
                                          put: true,
                                          contentId: content['_id']);
                                      break;
                                    case "orderedlist":
                                    case "unorderedlist":
                                      List list = content['content']['list'];
                                      listTextControllers = [];
                                      for (var item in list) {
                                        listTextControllers.add(
                                            TextEditingController(text: item));
                                      }
                                      showWidgetDialogue(
                                          content['type'] == 'orderedlist'
                                              ? 'Ordered List'
                                              : 'Unordered List',
                                          put: true,
                                          contentId: content['_id']);
                                      break;
                                    case 'link':
                                      textEditingController =
                                          TextEditingController(
                                              text: content['content']
                                                  ['label']);
                                      linkTextEditingController =
                                          TextEditingController(
                                              text: content['content']
                                                  ['linkText']);
                                      showWidgetDialogue('Link',
                                          put: true, contentId: content['_id']);
                                      break;
                                    case 'file':
                                      showWidgetDialogue('File',
                                          put: true, contentId: content['_id']);
                                      break;
                                    case "ask a question":
                                    case "tip":
                                    case "todo":
                                      showWidgetDialogue(
                                          content['type'] == "ask a question"
                                              ? 'Ask a question'
                                              : (content['type'] == "todo"
                                                  ? 'Todo'
                                                  : 'Tip'),
                                          put: true,
                                          contentId: content['_id']);
                                      break;
                                  }
                                },
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 8),
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: Colors.grey
                                                          .withOpacity(0.3),
                                                      offset:
                                                          const Offset(1.0, 0),
                                                      blurRadius: 10,
                                                      spreadRadius: 1)
                                                ]),
                                            child: Stack(
                                              clipBehavior: Clip.none,
                                              children: [
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  child: Row(
                                                    children: [
                                                      Flexible(
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                              border: Border(
                                                                  left: BorderSide(
                                                                      color: tax ==
                                                                              null
                                                                          ? appColorYellow
                                                                          : getColorFromHexString(tax
                                                                              .colorCode),
                                                                      width:
                                                                          4))),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        20),
                                                            child:
                                                                contentDataWidget,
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
                                                      alignment:
                                                          Alignment.centerRight,
                                                      clipBehavior: Clip.none,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Container(
                                                              decoration: BoxDecoration(
                                                                  color: getColorFromHexString(tax
                                                                      .colorCode),
                                                                  shape: BoxShape
                                                                      .circle),
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(6),
                                                              child: tax.fileName
                                                                          .substring(tax.fileName.length -
                                                                              3)
                                                                          .toLowerCase() ==
                                                                      'svg'
                                                                  ? ImageIcon(
                                                                      NetworkImage(
                                                                          Constants.capricsUploadsAPI +
                                                                              tax.fileName),
                                                                      size: 22,
                                                                      // color: Colors.white,
                                                                    )
                                                                  : Image
                                                                      .network(
                                                                      Constants
                                                                              .capricsUploadsAPI +
                                                                          tax.fileName,
                                                                      height:
                                                                          22,
                                                                      width: 22,
                                                                      // color: Colors.white,
                                                                    ),
                                                            ),
                                                            Container(
                                                              decoration: BoxDecoration(
                                                                  color: getColorFromHexString(tax
                                                                      .colorCode),
                                                                  borderRadius:
                                                                      const BorderRadius
                                                                          .only(
                                                                          topRight:
                                                                              Radius.circular(6))),
                                                              alignment:
                                                                  AlignmentDirectional
                                                                      .centerEnd,
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(4),
                                                              child: Text(
                                                                tax.name,
                                                                style: setTextStyle(
                                                                    11.5,
                                                                    FontWeight
                                                                        .w400,
                                                                    Colors
                                                                        .white),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          decoration: BoxDecoration(
                                                              color: getColorFromHexString(
                                                                  tax
                                                                      .colorCode),
                                                              borderRadius: const BorderRadius
                                                                  .only(
                                                                  topRight: Radius
                                                                      .circular(
                                                                          6))),
                                                          alignment:
                                                              AlignmentDirectional
                                                                  .centerEnd,
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 4,
                                                                  bottom: 4,
                                                                  right: 4,
                                                                  left: 9),
                                                          child: Text(
                                                            tax.name,
                                                            style: setTextStyle(
                                                                11.5,
                                                                FontWeight.w400,
                                                                Colors.white),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 20)
                                      ],
                                    ),
                                    Positioned(
                                        right: -4,
                                        top: -10,
                                        child: GestureDetector(
                                          onTap: () {
                                            deleteContent(content['_id']);
                                          },
                                          child: Container(
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.white,
                                                  boxShadow: [
                                                    BoxShadow(
                                                        color: Colors.grey
                                                            .withOpacity(0.3),
                                                        offset: const Offset(
                                                            1.0, 0),
                                                        blurRadius: 10,
                                                        spreadRadius: 1)
                                                  ]),
                                              padding: const EdgeInsets.all(2),
                                              child: const Icon(Icons.delete,
                                                  color: Colors.red)),
                                        )),
                                  ],
                                ),
                              );
                              break;
                          }
                          return contentWidget;
                        }).toList(),
                      ),
              ),
            )
          ],
        ),
        floatingActionButton: PopupMenuButton(
          surfaceTintColor: Colors.white,
          padding: const EdgeInsets.all(0),
          constraints:
              BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 2),
          offset: const Offset(-30, 30),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromRGBO(251, 227, 165, 1),
                  Color.fromRGBO(255, 195, 39, 1)
                ],
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.add,
                size: 40,
                color: Colors.white,
              ),
            ),
          ),
          itemBuilder: (context) {
            return contentTypes.map((e) {
              return PopupMenuItem(
                height: 40,
                onTap: () {
                  showWidgetDialogue(e);
                },
                child: Text(
                  e,
                  style: setTextStyle(14.0, FontWeight.w400),
                ),
              );
            }).toList();
          },
        ));
  }

  showWidgetDialogue(widgetName, {put = false, contentId}) {
    file = null;
    proofTitle = 'select a file';
    // listTextControllers = [TextEditingController()];
    setState(() {});
    showDialog(
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setStateFunc) {
              return AlertDialog(
                scrollable: true,
                title: Text('Add ${widgetName.toString().toLowerCase()}'),
                content: getContentWidget(widgetName, setStateFunc),
                actions: [
                  bottomSheetsButton(context, 'Save', () async {
                    setStateFunc(() {
                      saveClicked = true;
                    });
                    addContent(widgetName, widget.subtopicId, widget.tabId,
                        contents.length + 1, put,
                        contentId: contentId);
                    await Future.delayed(const Duration(milliseconds: 1500));
                    await getContents();
                    setStateFunc(() {
                      saveClicked = false;
                    });
                    popScreen(context);
                  }, tapped: saveClicked)
                ],
              );
            })).whenComplete(() {
      // quillController.clear();
      textEditingController.clear();
      linkTextEditingController.clear();
      listTextControllers = [TextEditingController()];
      selectedDomain = null;
      selectedTaxonomy = null;
    });
  }

  getContentWidget(widgetName, setStateFunc) {
    Widget widget = Container(height: 50, width: 50, color: Colors.red);
    switch (widgetName) {
      case 'Heading 1':
        widget = TextFormField(
          controller: textEditingController,
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 1',
              hintStyle: setTextStyle(18, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)),
          style: setTextStyle(18, FontWeight.bold),
        );
        break;
      case 'Heading 2':
        widget = TextFormField(
          controller: textEditingController,
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 2',
              hintStyle: setTextStyle(16, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)),
          style: setTextStyle(16, FontWeight.w800),
        );
        break;
      case 'Heading 3':
        widget = TextFormField(
          controller: textEditingController,
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 3',
              hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)),
          style: setTextStyle(14, FontWeight.w600),
        );
        break;
      case 'Domain':
        widget = DropdownButton2(
          isExpanded: true,
          underline: Container(),
          value: selectedDomain,
          buttonStyleData: ButtonStyleData(
              decoration: BoxDecoration(
                border: Border.all(
                    color: const Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.only(right: 10)),
          iconStyleData: const IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down_rounded)),
          hint: Text(
            'Domain',
            style: setTextStyle(14, FontWeight.w400, Colors.grey),
          ),
          dropdownStyleData: const DropdownStyleData(maxHeight: 150),
          items: allDomains.map((domain) {
            return DropdownMenuItem(
                value: domain,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Image.network(
                        Constants.capricsUploadsAPI + domain.fileName,
                        scale: 0.5,
                      ),
                      const SizedBox(width: 10),
                      Text(domain.name,
                          style: setTextStyle(14, FontWeight.w400))
                    ],
                  ),
                ));
          }).toList(),
          onChanged: (val) {
            setStateFunc(() {
              selectedDomain = val;
            });
          },
        );
        break;
      case 'Quote':
      case 'Code':
        widget = SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton2(
                isExpanded: true,
                underline: Container(),
                value: selectedTaxonomy,
                buttonStyleData: ButtonStyleData(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.1),
                          width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(right: 10)),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxonomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(maxHeight: 150),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(
                              Constants.capricsUploadsAPI + taxanomy.fileName,
                              scale: 0.5,
                            ),
                            const SizedBox(width: 10),
                            Text(taxanomy.name,
                                style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      ));
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: textEditingController,
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Enter ${widgetName.toString().toLowerCase()}',
                  hintStyle: setTextStyle(14, FontWeight.w400,
                      (widgetName == 'Code') ? Colors.white : Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                  filled: true,
                  fillColor:
                      (widgetName == 'Code') ? Colors.grey : Colors.transparent,
                ),
                cursorColor: Colors.black,
                minLines: 6,
                maxLines: 6,
                style: (widgetName == 'Quote')
                    ? setTextStyle(
                        12,
                        FontWeight.w400,
                      ).copyWith(fontStyle: FontStyle.italic)
                    : setTextStyle(12, FontWeight.w400,
                        (widgetName == 'Code') ? Colors.white : Colors.black),
              )
            ],
          ),
        );
        break;
      case 'Image':
      case 'Audio':
      case 'Video':
        widget = SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton2(
                isExpanded: true,
                underline: Container(),
                value: selectedTaxonomy,
                buttonStyleData: ButtonStyleData(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.1),
                          width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(right: 10)),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(maxHeight: 150),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(
                              Constants.capricsUploadsAPI + taxanomy.fileName,
                              scale: 0.5,
                            ),
                            const SizedBox(width: 10),
                            Text(taxanomy.name,
                                style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      ));
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    debugPrint('val ${val?.name}');
                    selectedTaxonomy = val;
                    debugPrint('val ${selectedTaxonomy?.name}');
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              TextFormField(
                readOnly: true,
                cursorColor: Colors.black,
                decoration: textInputDecoration.copyWith(
                    hintText: proofTitle,
                    hintStyle: setTextStyle(
                        14,
                        FontWeight.w400,
                        proofTitle == 'select a file'
                            ? Colors.grey
                            : Colors.black),
                    suffixIcon: Image.asset('assets/icons/link.png',
                        color: Colors.grey),
                    suffixIconConstraints: const BoxConstraints(
                        maxHeight: 18,
                        maxWidth: 45,
                        minHeight: 18,
                        minWidth: 45),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 13)),
                style: setTextStyle(14, FontWeight.w400),
                onTap: () {
                  pickFile(widgetName, setStateFunc);
                },
                validator: (val) {
                  if (proofTitle == 'select a file') {
                    return 'Please select an file.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: textEditingController,
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Enter caption',
                  hintStyle: setTextStyle(14, FontWeight.w400,
                      (widgetName == 'Code') ? Colors.white : Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                  filled: true,
                  fillColor:
                      (widgetName == 'Code') ? Colors.grey : Colors.transparent,
                ),
                cursorColor: Colors.black,
                minLines: 4,
                maxLines: 4,
                style: setTextStyle(14, FontWeight.w400, Colors.black),
              )
            ],
          ),
        );
        break;
      case 'Divider':
        widget = const Divider();
        break;
      case 'Ordered List':
      case 'Unordered List':
        widget = SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedTaxonomy,
                  buttonStyleData: ButtonStyleData(
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: const Color.fromRGBO(26, 35, 47, 0.1),
                            width: 1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.only(right: 10)),
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Taxanomy',
                    style: setTextStyle(14, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(maxHeight: 150),
                  items: allTaxanomy.map((taxanomy) {
                    return DropdownMenuItem(
                        value: taxanomy,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              Image.network(
                                Constants.capricsUploadsAPI + taxanomy.fileName,
                                scale: 0.5,
                              ),
                              const SizedBox(width: 10),
                              Text(taxanomy.name,
                                  style: setTextStyle(14.0, FontWeight.w400))
                            ],
                          ),
                        ));
                  }).toList(),
                  onChanged: (val) {
                    setStateFunc(() {
                      selectedTaxonomy = val;
                    });
                  },
                ),
                const SizedBox(
                  height: 15,
                ),
                Column(
                    mainAxisSize: MainAxisSize.min,
                    children: listTextControllers.map((e) {
                      int index = listTextControllers.indexOf(e);
                      return Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: TextFormField(
                                  controller: e,
                                  decoration: textInputDecoration.copyWith(
                                      hintText: 'Item ${index + 1}',
                                      hintStyle: setTextStyle(
                                          14, FontWeight.w400, Colors.grey),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 15)),
                                  cursorColor: Colors.black,
                                  style: setTextStyle(
                                      14, FontWeight.w400, Colors.black),
                                ),
                              ),
                              const SizedBox(width: 5),
                              GestureDetector(
                                onTap: () {
                                  listTextControllers
                                      .removeAt(listTextControllers.indexOf(e));
                                  setStateFunc(() {});
                                },
                                child: const Icon(
                                    Icons.remove_circle_outline_rounded),
                              )
                            ],
                          ),
                          const SizedBox(height: 5)
                        ],
                      );
                    }).toList()),
                const SizedBox(height: 8),
                ElevatedButton(
                    onPressed: () {
                      listTextControllers.add(TextEditingController());
                      setStateFunc(() {});
                    },
                    child: Text(
                      'Add item',
                      style: setTextStyle(14, FontWeight.w500),
                    ))
              ],
            ),
          ),
        );
        break;
      case 'Link':
        widget = SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton2(
                isExpanded: true,
                underline: Container(),
                value: selectedTaxonomy,
                buttonStyleData: ButtonStyleData(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.1),
                          width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(right: 10)),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(maxHeight: 150),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(
                              Constants.capricsUploadsAPI + taxanomy.fileName,
                              scale: 0.5,
                            ),
                            const SizedBox(width: 10),
                            Text(taxanomy.name,
                                style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      ));
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              TextFormField(
                controller: textEditingController,
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Link Label',
                  hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                ),
                cursorColor: Colors.black,
                style: setTextStyle(14, FontWeight.w400, Colors.black),
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: linkTextEditingController,
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Link',
                  hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                ),
                cursorColor: Colors.black,
                style: setTextStyle(14, FontWeight.w400, Colors.black),
              ),
            ],
          ),
        );
        break;
      case 'File':
      case 'PPT/PDF':
        widget = SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton2(
                isExpanded: true,
                underline: Container(),
                value: selectedTaxonomy,
                buttonStyleData: ButtonStyleData(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.1),
                          width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(right: 10)),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxonomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(maxHeight: 150),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(
                              Constants.capricsUploadsAPI + taxanomy.fileName,
                              scale: 0.5,
                            ),
                            const SizedBox(width: 10),
                            Text(taxanomy.name,
                                style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      ));
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              TextFormField(
                readOnly: true,
                cursorColor: Colors.black,
                decoration: textInputDecoration.copyWith(
                    hintText: proofTitle,
                    hintStyle: setTextStyle(
                        14,
                        FontWeight.w400,
                        proofTitle == 'select a file'
                            ? Colors.grey
                            : Colors.black),
                    suffixIcon: Image.asset('assets/icons/link.png',
                        color: Colors.grey),
                    suffixIconConstraints: const BoxConstraints(
                        maxHeight: 18,
                        maxWidth: 45,
                        minHeight: 18,
                        minWidth: 45),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 13)),
                style: setTextStyle(14, FontWeight.w400),
                onTap: () {
                  pickFile(widgetName, setStateFunc);
                },
                validator: (val) {
                  if (proofTitle == 'select a file') {
                    return 'Please select an file.';
                  }
                  return null;
                },
              ),
            ],
          ),
        );
        break;
      case 'Paragraph':
      case 'Ask a question':
      case 'Todo':
      case 'Tip':
      case 'HTML':
        widget = SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton2(
                isExpanded: true,
                underline: Container(),
                value: selectedTaxonomy,
                buttonStyleData: ButtonStyleData(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.1),
                          width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(right: 10)),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(maxHeight: 150),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(
                              Constants.capricsUploadsAPI + taxanomy.fileName,
                              scale: 0.5,
                            ),
                            const SizedBox(width: 10),
                            Text(taxanomy.name,
                                style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      ));
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(
                        color: const Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                    borderRadius: BorderRadius.circular(10)),
                // child: QuillProvider(
                //     configurations:
                //         QuillConfigurations(controller: quillController),
                //     child: Column(
                //       children: [
                //         ClipRRect(
                //           borderRadius: BorderRadius.circular(10),
                //           child: const QuillToolbar(
                //             configurations: QuillToolbarConfigurations(
                //               multiRowsDisplay: false,
                //               toolbarIconAlignment: WrapAlignment.start,
                //               toolbarIconCrossAlignment:
                //                   WrapCrossAlignment.start,
                //               toolbarSectionSpacing: 0,
                //             ),
                //           ),
                //         ),
                //         const Divider(
                //           color: Color.fromRGBO(26, 35, 47, 0.1),
                //           thickness: 1,
                //           height: 1,
                //         ),
                //         QuillEditor(
                //             configurations: QuillEditorConfigurations(
                //               scrollable: true,
                //               minHeight:
                //                   MediaQuery.of(context).size.height * 0.3,
                //               padding: const EdgeInsets.all(10),
                //             ),
                //             focusNode: FocusNode(),
                //             scrollController: ScrollController())
                //       ],
                //     )),
              ),
            ],
          ),
        );
        break;
      case 'Table':
        widget = SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton2(
                isExpanded: true,
                underline: Container(),
                value: selectedTaxonomy,
                buttonStyleData: ButtonStyleData(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.1),
                          width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(right: 10)),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(maxHeight: 150),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(
                              Constants.capricsUploadsAPI + taxanomy.fileName,
                              scale: 0.5,
                            ),
                            const SizedBox(width: 10),
                            Text(taxanomy.name,
                                style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      ));
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(height: 15),
              // DataTable(columns: tableColumns, rows: tableRows)
              // PlutoGrid(
              //     columns: columns,
              //     rows: rows
              // )
            ],
          ),
        );
    }

    return widget;
  }

  addContent(widgetName, subtopicId, tabId, priorityOrder, put,
      {contentId}) async {
    Map content = {};
    String type = widgetName.toString().toLowerCase().replaceAll(" ", "");
    var request = http.MultipartRequest(
        put ? 'PUT' : 'POST',
        Uri.parse(
            Constants.capricsBaseAPI + APIPath.createOrGetOrDeleteContent));
    request.headers.addAll({
      "Authorization": "Bearer ${Constants.accessTokenValue}",
      "Content-type": "multipart/form-data"
    });
    request.fields.addAll({
      "subTopicId": subtopicId,
      "tabId": tabId,
      "type": type,
      "priorityOrder": priorityOrder.toString(),
    });
    if (contentId != null) {
      request.fields.addAll({"courseContentId": contentId});
    }
    if (selectedTaxonomy != null) {
      request.fields.addAll({"taxonomyId": selectedTaxonomy!.id});
    }

    switch (widgetName) {
      case 'Image':
      case 'Audio':
      case 'Video':
      case 'File':
      case 'PPT/PDF':
        debugPrint('here 1');
        if (file != null) {
          request.files.add(http.MultipartFile(
            'file',
            file!.readAsBytes().asStream(),
            file!.lengthSync(),
            filename: file!.path,
          ));
        }
        if (textEditingController.text.isNotEmpty) {
          request.fields.addAll({
            "caption": textEditingController.text,
          });
        }
        var stream = await request.send();
        var response = await http.Response.fromStream(stream);
        debugPrint('response of create content: ${response.body}');
        debugPrint('here 2');
        break;
      case 'Heading 1':
      case 'Heading 2':
      case 'Heading 3':
        content = {'text': textEditingController.text.toString()};
        break;
      case 'Domain':
        content = {'domainId': selectedDomain?.id};
        break;
      case 'Paragraph':
      case 'Ask a question':
      case 'Todo':
      case 'Tip':
        content = {
          // 'textContent': QuillDeltaToHtmlConverter(toList(
          //         convert.jsonEncode(quillController.document.toDelta())))
          //     .convert(),
        };
        if (selectedTaxonomy != null) {
          content.addAll({"taxonomyId": selectedTaxonomy!.id});
        }
        if (widgetName == 'Ask a question') {
          type = 'ask a question';
        }
        break;
      case 'Quote':
        content = {"textContent": textEditingController.text};
        if (selectedTaxonomy != null) {
          content.addAll({"taxonomyId": selectedTaxonomy!.id});
        }
        break;
      case 'Code':
        content = {"code": textEditingController.text};
        if (selectedTaxonomy != null) {
          content.addAll({"taxonomyId": selectedTaxonomy!.id});
        }
        break;
      case 'Divider':
        break;
      case 'Ordered List':
      case 'Unordered List':
        List items = [];
        for (var item in listTextControllers) {
          if (item.text.isNotEmpty) {
            items.add(item.text);
          }
        }
        content = {"list": items};
        if (selectedTaxonomy != null) {
          content.addAll({"taxonomyId": selectedTaxonomy!.id});
        }
        break;
      case 'Link':
        content = {
          "linkText": textEditingController.text,
          "label": linkTextEditingController.text,
        };
        if (selectedTaxonomy != null) {
          content.addAll({"taxonomyId": selectedTaxonomy!.id});
        }
        break;
      case 'HTML':
        content = {
          // 'html': QuillDeltaToHtmlConverter(toList(
          //         convert.jsonEncode(quillController.document.toDelta())))
          //     .convert(),
        };
        if (selectedTaxonomy != null) {
          content.addAll({"taxonomyId": selectedTaxonomy!.id});
        }
        if (widgetName == 'Ask a question') {
          type = 'ask a question';
        }
        break;
    }
    if (widgetName != 'Image' &&
        widgetName != 'Audio' &&
        widgetName != 'Video' &&
        widgetName != 'File' &&
        widgetName != 'PPT/PDF') {
      createCall(
          subtopicId, tabId, type, priorityOrder, content, put, contentId);
    }
  }

  createCall(subtopicId, tabId, type, priorityOrder, content, put, contentId) {
    createContentByTab(
        context, subtopicId, tabId, type, priorityOrder, content, put,
        contentId: contentId);
  }
}
