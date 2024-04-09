import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/helperFunctions/delta_json_to_list.dart';
import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/create_or_patch_topic.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_methodologies.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_skills.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_topic_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/drop_down_button_style.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_quill/flutter_quill.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:multi_select_flutter/util/multi_select_list_type.dart';
import 'dart:convert' as convert;

class AddOrUpdateTopic extends StatefulWidget {
  final NewCourseModel newCourse;
  final bool isPatch;
  final String topicId;
  const AddOrUpdateTopic(
      {super.key,
      required this.newCourse,
      this.isPatch = false,
      this.topicId = ''});

  @override
  State<AddOrUpdateTopic> createState() => _AddOrUpdateTopicState();
}

class _AddOrUpdateTopicState extends State<AddOrUpdateTopic> {
  late final NewCourseModel newCourse;
  // late final QuillController quillController = QuillController.basic();
  TextEditingController topicNameController = TextEditingController();
  final schoolData = DummyData.dummySchool;
  String gradeName = '_', subjectName = '_';
  List selectedSkill = [], selectedMethodology = [];
  List skillList = [], methodologyList = [];
  bool showError = false;

  @override
  void initState() {
    super.initState();
    newCourse = widget.newCourse;
    getGrades().then((value) {
      for (GradeModel grade in value) {
        if (grade.gradeId == newCourse.classId) {
          gradeName = grade.gradeName;
          break;
        }
      }
      // debugPrint('value: $value // ${Constants.currentBranchId}');
      setState(() {});
    });
    getMasterSubjects().then((value) {
      for (var subject in value) {
        if (subject.id == newCourse.subjectId) {
          subjectName = subject.name!;
          break;
        }
      }
    });

    getSkills().then((value) {
      for (var skill in value) {
        skillList.add([skill.name, skill.id]);
      }
      if (mounted) {
        setState(() {});
      }
      // skillList = value;
    });
    getMethodologies().then((value) {
      for (var methodology in value) {
        methodologyList.add([methodology.name, methodology.id]);
      }
      setState(() {});
    });
    if (widget.isPatch) {
      getTopicDetails(widget.newCourse.id, widget.topicId).then((value) {
        topicNameController =
            TextEditingController(text: value['topic']['topicName']);
        selectedSkill = value['topic']['skills'] as List;
        selectedMethodology = value['topic']['methodologies'] as List;
      });
    } else {
      // quillController = QuillController.basic();
      topicNameController = TextEditingController();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(
              context, widget.isPatch ? 'Update Topic' : 'Add Topic'),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Container(
                    height: 90,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              offset: const Offset(2, 5),
                              blurRadius: 20,
                              spreadRadius: 1)
                        ]),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 100,
                            height: 90,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                ((newCourse.fileName ?? '').contains('s3') &&
                                        newCourse.fileName != null)
                                    ? newCourse.fileName!
                                    : Constants.capricsUploadsAPI +
                                        (newCourse.fileName ?? ''),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    newCourse.name!,
                                    style: setTextStyle(14, FontWeight.w600),
                                    softWrap: true,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    '$gradeName $subjectName',
                                    style: setTextStyle(12, FontWeight.w400),
                                  ),
                                  // Text(schoolData[0]['description']!, softWrap: true, maxLines: 2, style: setTextStyle(10, FontWeight.w400), overflow: TextOverflow.ellipsis,)
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    'Add Your Topic',
                    style: setTextStyle(18, FontWeight.w600),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  TextFormField(
                    controller: topicNameController,
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: 'Topic Name',
                        hintStyle:
                            setTextStyle(16.0, FontWeight.w400, Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 13)),
                    style: setTextStyle(16.0, FontWeight.w400),
                    onTap: () {},
                    validator: (val) {
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  // Container(
                  //   decoration: BoxDecoration(
                  //       border: Border.all(
                  //           color: const Color.fromRGBO(26, 35, 47, 0.1),
                  //           width: 1),
                  //       borderRadius: BorderRadius.circular(10)),
                  //   child: QuillProvider(
                  //       configurations:
                  //           QuillConfigurations(controller: quillController),
                  //       child: Column(
                  //         children: [
                  //           ClipRRect(
                  //             borderRadius: BorderRadius.circular(10),
                  //             child: const QuillToolbar(
                  //               configurations: QuillToolbarConfigurations(
                  //                 multiRowsDisplay: false,
                  //                 toolbarIconAlignment: WrapAlignment.start,
                  //                 toolbarIconCrossAlignment:
                  //                     WrapCrossAlignment.start,
                  //                 toolbarSectionSpacing: 0,
                  //               ),
                  //             ),
                  //           ),
                  //           const Divider(
                  //             color: Color.fromRGBO(26, 35, 47, 0.1),
                  //             thickness: 1,
                  //             height: 1,
                  //           ),
                  //           QuillEditor(
                  //               configurations: QuillEditorConfigurations(
                  //                 scrollable: true,
                  //                 minHeight:
                  //                     MediaQuery.of(context).size.height * 0.3,
                  //                 padding: const EdgeInsets.all(10),
                  //               ),
                  //               focusNode: FocusNode(),
                  //               scrollController: ScrollController())
                  //         ],
                  //       )),
                  // ),
                  const SizedBox(
                    height: 15,
                  ),
                  MultiSelectDialogField(
                    title: Text(
                      'Skills',
                      style: setTextStyle(18, FontWeight.w500),
                    ),
                    initialValue: selectedSkill,
                    buttonText: Text(
                      'Skill',
                      style: setTextStyle(
                        16,
                        FontWeight.w400,
                        Colors.grey,
                      ),
                    ),
                    buttonIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                    decoration: multiSelectDropdownStyle,
                    selectedItemsTextStyle: setTextStyle(16.0, FontWeight.w400),
                    items: skillList
                        .map((e) => MultiSelectItem(e[1], e[0]))
                        .toList(),
                    listType: MultiSelectListType.CHIP,
                    onConfirm: (values) {
                      selectedSkill = values;
                      // debugPrint('###skills: $selectedSkill');
                    },
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  MultiSelectDialogField(
                    title: Text(
                      'Methodologies',
                      style: setTextStyle(18, FontWeight.w500),
                    ),
                    buttonText: Text(
                      'Methodology',
                      style: setTextStyle(
                        16,
                        FontWeight.w400,
                        Colors.grey,
                      ),
                    ),
                    initialValue: selectedMethodology,
                    buttonIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                    decoration: multiSelectDropdownStyle,
                    selectedItemsTextStyle: setTextStyle(16.0, FontWeight.w400),
                    items: methodologyList
                        .map((e) => MultiSelectItem(e[1], e[0]))
                        .toList(),
                    listType: MultiSelectListType.CHIP,
                    onConfirm: (values) {
                      selectedMethodology = values;
                      // debugPrint('methods: $selectedMethodology');
                    },
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Visibility(
                    visible: showError,
                    child: Text(
                      'One or more fields are missing!',
                      style: setTextStyle(12, FontWeight.normal,
                          const Color.fromRGBO(240, 41, 41, 1)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 20),
                    child: yellowRoundedButton(() {
                      if (topicNameController.text
                              .isEmpty /*|| quillController.document.isEmpty() ||
                          selectedSkill.isEmpty || selectedMethodology.isEmpty*/
                          ) {
                        showError = true;
                        setState(() {});
                      } else {
                        showError = false;
                        setState(() {});
                        // debugPrint('doc: ${convert.jsonDecode(convert.jsonEncode(quillController.document.toDelta()))}');
                        // createOrPatchTopic(
                        //     context,
                        //     topicNameController.text,
                        //     toList(convert.jsonEncode(
                        //         quillController.document.toDelta())),
                        //     selectedSkill,
                        //     selectedMethodology,
                        //     newCourse,
                        //     widget.topicId,
                        //     widget.isPatch);
                      }
                    }, 'Save'),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    ));
  }
}
