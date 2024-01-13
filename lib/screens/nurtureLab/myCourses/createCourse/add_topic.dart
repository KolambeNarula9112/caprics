import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/subtopics_view.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_methodologies.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_skills.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:multi_dropdown/multiselect_dropdown.dart';

class AddTopic extends StatefulWidget {
  final NewCourseModel newCourse;
  const AddTopic({super.key, required this.newCourse});

  @override
  State<AddTopic> createState() => _AddTopicState();
}

class _AddTopicState extends State<AddTopic> {

  late final NewCourseModel newCourse;
  final QuillController quillController = QuillController.basic();
  final TextEditingController topicNameController = TextEditingController();
  final schoolData = DummyData.dummySchool;
  String gradeName = '_', subjectName = '_';
  List selectedSkill = [], selectedMethodology = [];
  List skillList = [], methodologyList = [];
  bool showError = false;

  @override
  void initState() {
    super.initState();
    newCourse = widget.newCourse;
    getGrades(context, Constants.currentBranchId).then((value) {
      List classIds = [];
      for(GradeModel grade in value) {
        if(grade.gradeId == newCourse.classId){
          gradeName = grade.gradeName;
          break;
        }
      }
      // debugPrint('value: $value // ${Constants.currentBranchId}');
      setState(() {});
    });
    getSubjects().then((value) {
      for(var subject in value) {
        if(subject[1] == newCourse.subjectId){
          subjectName = subject[0];
          break;
        }
      }
    });

    getSkills().then((value) {
      skillList = value;
    });
    getMethodologies().then((value) {
      methodologyList = value;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Add Topic'),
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
                              spreadRadius: 1
                          )
                        ]
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              Constants.capricsUploadsAPI + newCourse.fileName!,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(newCourse.name!, style: setTextStyle(14, FontWeight.w600),softWrap: true, maxLines: 2, overflow: TextOverflow.ellipsis,),
                                  Text('$gradeName $subjectName', style: setTextStyle(12, FontWeight.w400),),
                                  // Html(data: newCourse.outcome, shrinkWrap: true,),
                                  Text(schoolData[0]['description']!, softWrap: true, maxLines: 2, style: setTextStyle(10, FontWeight.w400), overflow: TextOverflow.ellipsis,)
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 15,),
                  Text('Add Your Topic', style: setTextStyle(18, FontWeight.w600),),
                  const SizedBox(height: 15,),
                  TextFormField(
                    controller: topicNameController,
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: 'Topic Name',
                        hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                    ),
                    style: setTextStyle(16.0, FontWeight.w400),
                    onTap: () {},
                    validator: (val) {
                      return null;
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
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedSkill.isNotEmpty? selectedSkill: null,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      'Skill',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey, ),
                    ),
                    items: skillList.map((skill) {
                      return DropdownMenuItem(
                          value: skill,
                          child: Text(
                            skill[0],
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedSkill = val as List;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                MultiSelectDropDown(
                    hint: 'Skill',
                    suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                    hintStyle: setTextStyle(
                      16,
                      FontWeight.w400,
                      Colors.grey,
                    ),
                    inputDecoration: BoxDecoration(
                      border: Border.all(color: const Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    onOptionSelected: (options) {},
                    options: skillList.map((e) {
                      return ValueItem(label: e[0], value: e[1]);
                    }).toList()),
                const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedMethodology.isNotEmpty? selectedMethodology: null,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      'Methodology',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey),
                    ),
                    items: methodologyList.map((methodology) {
                      return DropdownMenuItem(
                          value: methodology,
                          child: Text(
                            methodology[0],
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (changedSubject) {
                      setState(() {
                        selectedMethodology = changedSubject as List;
                      });
                    },
                  ),
                  Visibility(
                    visible: showError,
                    child: Text(
                      'One or more fields are missing!',
                      style: setTextStyle(12, FontWeight.normal, const Color.fromRGBO(240, 41, 41, 1)),
                    ),
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton(() {
                      if(
                        quillController.document.isEmpty() || topicNameController.text.isEmpty ||
                        selectedSkill.isEmpty || selectedMethodology.isEmpty
                      ) {
                        showError = true;
                        setState(() {});
                      } else {
                        showError = false;
                        setState(() {});
                        nextScreenReplacement(context, const SubtopicsView());
                      }
                    }, 'Save'),
                  ),
                ],
              ),
            ),
          )
        ],
      )
    );
  }
}
