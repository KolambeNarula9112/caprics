import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/courseModels/course_knowledge_gained.dart';
import 'package:caprics/models/createCourseModels/created_course_model.dart';
import 'package:caprics/services/nurtureLab/myCourses/create_course.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class AddKnowledge extends StatefulWidget {
  final Map courseDetails;
  final CreatedCourseModel? createdCourse;
  final bool isEdit;
  const AddKnowledge({required this.courseDetails, this.createdCourse, required this.isEdit, super.key});

  @override
  State<AddKnowledge> createState() => _AddKnowledgeState();
}

class _AddKnowledgeState extends State<AddKnowledge> {
  late Map courseDetails;
  List knowledge = [[]];
  List knowledgeControllers = [];
  bool showError = false;

  @override
  void initState() {
    super.initState();
    courseDetails = widget.courseDetails;
    // debugPrint('##in knowledge init: $courseDetails');
    // debugPrint('in knowledge init: ${(QuillDeltaToHtmlConverter(courseDetails['outcome']).convert())}');
    knowledgeControllers.add([TextEditingController(), TextEditingController()]);
    if(widget.isEdit) {
      knowledgeControllers = [];
      knowledge = [];
      for(CourseKnowledgeGained knowledgePoint in (widget.createdCourse?.knowledgeGained??[])) {
        knowledge.add([]);
        knowledgeControllers.add([TextEditingController(text: knowledgePoint.name), TextEditingController(text: knowledgePoint.points.toString())]);
      }
    }
  }



  addKnowledgeObjectFunction() {
    knowledge.add([]);
    knowledgeControllers.add([TextEditingController(), TextEditingController()]);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Knowledge', addKnowledge: true,
              addKnowledgeFunction: addKnowledgeObjectFunction),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: appColorYellow,
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black)),
                                ),
                              ),
                              Icon(
                                Icons.check_circle,
                                color: appColorYellow,
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black)),
                                ),
                              ),
                              Icon(
                                Icons.check_circle,
                                color: appColorYellow,
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black)),
                                ),
                              ),
                              Icon(
                                Icons.check_circle,
                                color: appColorYellow,
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'Step 1',
                              style: setTextStyle(14, FontWeight.w400),
                            ),
                            const Expanded(child: SizedBox()),
                            Text(
                              'Step 2',
                              style: setTextStyle(14, FontWeight.w400),
                            ),
                            const Expanded(child: SizedBox()),
                            Text(
                              'Step 3',
                              style: setTextStyle(14, FontWeight.w400),
                            ),
                            const Expanded(child: SizedBox()),
                            Text(
                              'Step 4',
                              style: setTextStyle(14, FontWeight.w400),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Column(
                      children: knowledge.map((e) {
                        int index = knowledge.indexOf(e);
                        return Column(
                          children: [
                            const SizedBox(height: 15),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  flex: 12,
                                  child: TextFormField(
                                    controller: knowledgeControllers[index][0],
                                    cursorColor: Colors.black,
                                    decoration: textInputDecoration.copyWith(
                                        hintText: 'Name',
                                        hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                                    ),
                                    style: setTextStyle(16.0, FontWeight.w400),
                                    onChanged: (val) {
                                      // debugPrint('name: ${knowledgeControllers[index][0].text}');
                                    },
                                  ),
                                ),
                                const Expanded(
                                    flex: 1,
                                    child: SizedBox()),
                                Expanded(
                                  flex: 4,
                                  child: TextFormField(
                                    controller: knowledgeControllers[index][1],
                                    cursorColor: Colors.black,
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    decoration: textInputDecoration.copyWith(
                                        hintText: 'Pts',
                                        hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                                    ),
                                    style: setTextStyle(16.0, FontWeight.w400),
                                    onChanged: (val) {
                                      // debugPrint('pts: ${knowledgeControllers[index][1].text}');
                                    },
                                  ),
                                ),
                                const Expanded(
                                    flex: 1,
                                    child: SizedBox()),
                                if(index !=0)
                                  GestureDetector(
                                  onTap: () {
                                    knowledge.removeAt(index);
                                    knowledgeControllers.removeAt(index);
                                    setState(() {});
                                  },
                                  child: ImageIcon(
                                    const AssetImage('assets/icons/trash.png'),
                                    color: appColorRed,
                                    size: 30,
                                  ),
                                )
                                else
                                  GestureDetector(
                                    onTap: () {
                                    },
                                    child: const ImageIcon(
                                      AssetImage('assets/icons/trash.png'),
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        );
                      }).toList()
                  ),
                  Visibility(
                    visible: showError,
                    child: Text(
                      'At least one knowledge point is required!',
                      style: setTextStyle(12, FontWeight.normal, const Color.fromRGBO(240, 41, 41, 1)),
                    ),
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton(() {
                      if(knowledgeControllers[0][0].text.isEmpty || knowledgeControllers[0][1].text.isEmpty) {
                        showError = true;
                        setState(() {});
                      }
                      else {
                        List knowledgeGained = [];
                        showError = false;
                        setState(() {});
                        for(int i=0; i<knowledge.length; i++) {
                          if(knowledgeControllers[i][0].text.isNotEmpty && knowledgeControllers[i][1].text.isNotEmpty) {
                            Map map = {
                              "name": knowledgeControllers[i][0].text,
                              "points": (int.parse(knowledgeControllers[i][1].text)),
                            };
                            knowledgeGained.add((map));
                          }
                        }
                        courseDetails['knowledgeGained'] = knowledgeGained;
                        // debugPrint('knowledge gained: $knowledgeGained');
                        // debugPrint('data: $courseDetails');
                        createCourse(context, courseDetails, widget.isEdit, widget.createdCourse?.id);
                      }
                      //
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
