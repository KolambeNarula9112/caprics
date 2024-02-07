import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/delta_json_to_list.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/content/create_content.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

class AddContent extends StatefulWidget {
  final String tabName, tabId, subTopicName, subtopicId;
  const AddContent({
    super.key,
    required this.tabName, required this.tabId, required this.subTopicName, required this.subtopicId
  });

  @override
  State<AddContent> createState() => _AddContentState();
}

class _AddContentState extends State<AddContent> {
  final String dummyText = 'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehi donec vehicula placerat tortor. Eu fames adipiscing praesent at. Nullam malesuada pellentesque enim malesuada scelerisque diam aliquam. Elementum id elementum odio venenatis sed amet.Lorem ipsum dolor sit amet consectetur lam malesuada pellentesque enim.';
  List<Widget> myWidgetItems = [];

  List contentTypes = [
    'Heading 1',
    'Heading 2',
    'Heading 3',
    'Domain',
    'Paragraph',
    'Ask a question',
    'To do',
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
  final QuillController quillController = QuillController.basic();


  @override
  void initState() {
    super.initState();
    getDomains().then((data) {
      allDomains = data;
    });
    getTaxanomies().then((data) {
      allTaxanomy = data;
    });
    myWidgetItems = [
      Column(
        mainAxisSize: MainAxisSize.min,
        key: const ValueKey(1),
        children: [
          IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  decoration:
                  BoxDecoration(shape: BoxShape.circle, color: appColorYellow),
                  padding: const EdgeInsets.all(5),
                  child: const ImageIcon(
                    AssetImage('assets/icons/web.png'),
                    color: Colors.white,
                  ),
                ),
                const VerticalDivider(),
                Text(
                  'Domain Name',
                  style: setTextStyle(15, FontWeight.w400,
                      Colors.black.withOpacity(0.38)),
                )
              ],
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        key: const ValueKey(2),
        children: [
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        offset: const Offset(1.0, 0),
                        blurRadius: 1,
                        spreadRadius: 2)
                  ]),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(100),
                                bottomLeft: Radius.circular(100),
                              ),
                              border: Border.all(color: appColorYellow, width: 2)),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                            child: Text(
                              dummyText,
                              style: setTextStyle(12, FontWeight.w400),
                              softWrap: true,
                              textAlign: TextAlign.justify,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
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
                                  color: appColorYellow,
                                  shape: BoxShape.circle),
                              padding: const EdgeInsets.all(6),
                              child: Image.asset(
                                'assets/icons/flashbulbOn.png',
                                height: 22,
                                width: 22,
                                // color: Colors.white,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: appColorYellow,
                                  borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(6))),
                              alignment: AlignmentDirectional.centerEnd,
                              padding: const EdgeInsets.all(4),
                              child: Text(
                                'Knowledge',
                                style: setTextStyle(
                                    11.5, FontWeight.w400, Colors.white),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: appColorYellow,
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(6))),
                          alignment: AlignmentDirectional.centerEnd,
                          padding: const EdgeInsets.only(
                              top: 4, bottom: 4, right: 4, left: 9),
                          child: Text(
                            'Knowledge',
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
          ),
          const SizedBox(height: 15),
        ],
      )
    ];
  }

  updateMyList(oldIndex, newIndex) {
    setState(() {
      if(oldIndex < newIndex) {
        newIndex--;
      }
      final item = myWidgetItems.removeAt(oldIndex);
      myWidgetItems.insert(newIndex, item);
      HapticFeedback.vibrate();
    });
  }

  Future pickFile(type, setStateFunc) async{
    FileType fileType = FileType.any;
    if(type == 'Image') {
      fileType = FileType.image;
    } else if(type == 'Audio') {
      fileType = FileType.audio;
    } else if(type == 'Video') {
      fileType = FileType.video;
    }
    FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: fileType
    );
    if(result == null) return;
    final imageTemp = File(result.files.single.path ?? "");
    List? path;
    file = imageTemp;
    path = file!.path.split('/');
    proofTitle = path[path.length-1].toString();
    setStateFunc(() {});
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
                  padding: const EdgeInsets.only(right: 20, top: 20, left: 20),
                  child: ReorderableListView(
                    shrinkWrap: true,
                    onReorder: (int oldIndex, int newIndex) =>
                        updateMyList(oldIndex, newIndex),
                    children: myWidgetItems.map((e) => e).toList(),
                  )),
            )
          ],
        ),
        floatingActionButton: PopupMenuButton(
          surfaceTintColor: Colors.white,
          padding: const EdgeInsets.all(0),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height/2
          ),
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
                  HapticFeedback.vibrate();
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

  showWidgetDialogue(widgetName) {
    file = null;
    proofTitle = 'select a file';
    listTextControllers = [TextEditingController()];
    setState(() {});
    showDialog(
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setStateFunc) {
          return AlertDialog(
            scrollable: true,
            title: Text('Add ${widgetName.toString().toLowerCase()}'),
            content: getContentWidget(widgetName, setStateFunc),
            actions: [
              bottomSheetsButton(
                  context, 'Save',
                      () {
                    for(var e in listTextControllers) {
                      debugPrint('list ${e.text}');
                    }
                    addContent(widgetName, widget.subtopicId, widget.tabId, 7);
                    popScreen(context);
                  })
            ],
          );
        })
    ).whenComplete(() {
      quillController.clear();
      textEditingController.clear();
      selectedDomain = null;
      selectedTaxonomy = null;
    });
  }

  getContentWidget(widgetName, setStateFunc) {
    Widget widget = Container(height: 50, width: 50, color: Colors.red);
    switch(widgetName) {
      case 'Heading 1':
        widget = TextFormField(
          controller: textEditingController,
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 1',
              hintStyle: setTextStyle(18, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)
          ),
          style: setTextStyle(18, FontWeight.bold),
        );
        break;
      case 'Heading 2':
        widget = TextFormField(
          controller: textEditingController,
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 2',
              hintStyle: setTextStyle(16, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)
          ),
          style: setTextStyle(16, FontWeight.w800),
        );
        break;
      case 'Heading 3':
        widget = TextFormField(
          controller: textEditingController,
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 3',
              hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)
          ),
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
                    color: const Color.fromRGBO(26, 35, 47, 0.1),
                    width: 1),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.only(right: 10)
          ),
          iconStyleData: const IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down_rounded)),
          hint: Text(
            'Domain',
            style: setTextStyle(14, FontWeight.w400, Colors.grey),
          ),
          dropdownStyleData: const DropdownStyleData(
              maxHeight: 150
          ),
          items: allDomains.map((domain) {
            return DropdownMenuItem(
                value: domain,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Image.network(Constants.capricsUploadsAPI+ domain.fileName, scale: 0.5,),
                      const SizedBox(width: 10),
                      Text(domain.name, style: setTextStyle(14, FontWeight.w400))
                    ],
                  ),
                )
            );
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
                    padding: const EdgeInsets.only(right: 10)
                ),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                ),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                            const SizedBox(width: 10),
                            Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      )
                  );
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Enter ${widgetName.toString().toLowerCase()}',
                  hintStyle: setTextStyle(14, FontWeight.w400, (widgetName == 'Code')? Colors.white: Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                  filled: true,
                  fillColor: (widgetName == 'Code')? Colors.grey: Colors.transparent,
                ),
                cursorColor: Colors.black,
                minLines: 6,
                maxLines: 6,
                style: (widgetName == 'Quote')?
                setTextStyle(
                  12,
                  FontWeight.w400,
                ).copyWith(fontStyle: FontStyle.italic):
                setTextStyle(12, FontWeight.w400, (widgetName == 'Code')? Colors.white: Colors.black),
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
                    padding: const EdgeInsets.only(right: 10)
                ),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                ),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                            const SizedBox(width: 10),
                            Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      )
                  );
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    debugPrint('val ${val?.name}');
                    selectedTaxonomy = val;
                    debugPrint('val ${selectedTaxonomy?.name}');
                  });
                },
              ),
              const SizedBox(height: 15,),
              TextFormField(
                readOnly: true,
                cursorColor: Colors.black,
                decoration: textInputDecoration.copyWith(
                    hintText: proofTitle,
                    hintStyle: setTextStyle(14, FontWeight.w400, proofTitle == 'select a file'? Colors.grey: Colors.black),
                    suffixIcon: Image.asset('assets/icons/link.png', color: Colors.grey),
                    suffixIconConstraints: const BoxConstraints(maxHeight: 18, maxWidth: 45, minHeight: 18, minWidth: 45),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                ),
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
                  hintStyle: setTextStyle(14, FontWeight.w400, (widgetName == 'Code')? Colors.white: Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                  filled: true,
                  fillColor: (widgetName == 'Code')? Colors.grey: Colors.transparent,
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
                      padding: const EdgeInsets.only(right: 10)
                  ),
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  hint: Text(
                    'Taxanomy',
                    style: setTextStyle(14, FontWeight.w400, Colors.grey),
                  ),
                  dropdownStyleData: const DropdownStyleData(
                      maxHeight: 150
                  ),
                  items: allTaxanomy.map((taxanomy) {
                    return DropdownMenuItem(
                        value: taxanomy,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                              const SizedBox(width: 10),
                              Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                            ],
                          ),
                        )
                    );
                  }).toList(),
                  onChanged: (val) {
                    setStateFunc(() {
                      selectedTaxonomy = val;
                    });
                  },
                ),
                const SizedBox(height: 15,),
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
                                      hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 15)
                                  ),
                                  cursorColor: Colors.black,
                                  style: setTextStyle(14, FontWeight.w400, Colors.black),
                                ),
                              ),
                              const SizedBox(width: 5),
                              GestureDetector(
                                onTap: () {
                                  listTextControllers.removeAt(listTextControllers.indexOf(e));
                                  setStateFunc(() {});
                                },
                                child: const Icon(Icons.remove_circle_outline_rounded),
                              )
                            ],
                          ),
                          const SizedBox(height: 5)
                        ],
                      );
                    }).toList()
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                    onPressed: () {
                      listTextControllers.add(TextEditingController());
                      setStateFunc(() {});
                    },
                    child: Text(
                      'Add item',
                      style: setTextStyle(14, FontWeight.w500),
                    )
                )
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
                    padding: const EdgeInsets.only(right: 10)
                ),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                ),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                            const SizedBox(width: 10),
                            Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      )
                  );
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(height: 15,),
              TextFormField(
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
                    padding: const EdgeInsets.only(right: 10)
                ),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                ),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                            const SizedBox(width: 10),
                            Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      )
                  );
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(height: 15,),
              TextFormField(
                readOnly: true,
                cursorColor: Colors.black,
                decoration: textInputDecoration.copyWith(
                    hintText: proofTitle,
                    hintStyle: setTextStyle(14, FontWeight.w400, proofTitle == 'select a file'? Colors.grey: Colors.black),
                    suffixIcon: Image.asset('assets/icons/link.png', color: Colors.grey),
                    suffixIconConstraints: const BoxConstraints(maxHeight: 18, maxWidth: 45, minHeight: 18, minWidth: 45),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                ),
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
      case 'To do':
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
                    padding: const EdgeInsets.only(right: 10)
                ),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                ),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                            const SizedBox(width: 10),
                            Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      )
                  );
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(height: 15,),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(color: const Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                    borderRadius: BorderRadius.circular(10)
                ),
                child:
                QuillProvider(
                    configurations: QuillConfigurations(controller: quillController),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: const QuillToolbar(
                            configurations: QuillToolbarConfigurations(
                              multiRowsDisplay: false,
                              toolbarIconAlignment: WrapAlignment.start,
                              toolbarIconCrossAlignment: WrapCrossAlignment.start,
                              toolbarSectionSpacing: 0,
                            ),
                          ),
                        ),
                        const Divider(color: Color.fromRGBO(26, 35, 47, 0.1), thickness: 1, height: 1,),
                        QuillEditor(
                            configurations: QuillEditorConfigurations(
                              scrollable: true,
                              minHeight: MediaQuery.of(context).size.height*0.3,
                              padding: const EdgeInsets.all(10),
                            ),
                            focusNode: FocusNode(),
                            scrollController: ScrollController()
                        )
                      ],
                    )),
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
                    padding: const EdgeInsets.only(right: 10)
                ),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                ),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                            const SizedBox(width: 10),
                            Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      )
                  );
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

  addContent(widgetName, subtopicId, tabId, priorityOrder) async{
    Map content = {};
    String type = widgetName.toString().toLowerCase().replaceAll(" ", "") ;
    var request = http.MultipartRequest('POST', Uri.parse(Constants.capricsBaseAPI + APIPath.createContent));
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

    switch(widgetName) {
      case 'Heading 1':
      case 'Heading 2':
      case 'Heading 3':
        content = {
          'text': textEditingController.text.toString()
        };
        createCall(subtopicId, tabId, type, priorityOrder, content);
        break;
      case 'Image':
      case 'Audio':
      case 'Video':
        debugPrint('here 1');
        if(file != null) {
          request.files.add(
              http.MultipartFile(
                'file',
                file!.readAsBytes().asStream(),
                file!.lengthSync(),
                filename: file!.path,
              )
          );
        }
        if(textEditingController.text.isNotEmpty) {
          request.fields.addAll({
            "caption": textEditingController.text,
          });
        }
        if(selectedTaxonomy != null) {
          request.fields.addAll({
            "taxonomyId": selectedTaxonomy!.id
          });
        }
        var stream = await request.send();
        var response = await http.Response.fromStream(stream);
        debugPrint('response of create content: ${response.body}');
        debugPrint('here 2');
        break;
      case 'Domain':
        // type = 'domain';
        content = {
          'domainId': selectedDomain?.id
        };
        createCall(subtopicId, tabId, type, priorityOrder, content);
        break;
      case 'Paragraph':
        content = {
          'textContent': QuillDeltaToHtmlConverter(toList(convert.jsonEncode(quillController.document.toDelta()))).convert()
        };
        String? taxanomyId;
        if(selectedTaxonomy != null){
          taxanomyId = selectedTaxonomy?.id;
        }
        createCall(subtopicId, tabId, type, priorityOrder, content, taxanomyId: selectedTaxonomy?.id);
        break;
    }




    // createContentByTab(context, subtopicId, tabId, type, priorityOrder, contentForm);
  }

  createCall(subtopicId, tabId, type, priorityOrder, content, {taxanomyId}) {
    createContentByTab(context, subtopicId, tabId, type, priorityOrder, content, taxanomyId: taxanomyId);
  }
}
