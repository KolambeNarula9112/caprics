import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_content.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/create_subtopic.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:flutter/material.dart';
import 'package:caprics/widgets/text_style_widgets.dart';

class AddSubtopic extends StatefulWidget {
  final NewCourseModel newCourse;
  final String topicId;
  const AddSubtopic({super.key, required this.newCourse, required this.topicId});

  @override
  State<AddSubtopic> createState() => _AddSubtopicState();
}

class _AddSubtopicState extends State<AddSubtopic> {
  final schoolData = DummyData.dummySchool;
  final TextEditingController subtopicNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  late final NewCourseModel newCourse;
  String gradeName = '_', subjectName = '_';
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
        if(subject.id == newCourse.subjectId){
          subjectName = subject.name!;
          break;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Add Sub-Topic'),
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
                            )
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
                  const SizedBox(height: 15,),
                  TextFormField(
                    controller: subtopicNameController,
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: 'Subtopic Name',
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
                  TextFormField(
                    controller: descriptionController,
                    decoration: bottomSheetTextInputDecoration.copyWith(
                      hintText: 'Description',
                      hintStyle: setTextStyle(16, FontWeight.w400, Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                    ),
                    cursorColor: Colors.black,
                    onChanged: (val) {
                      setState((){
                      });
                    },
                    minLines: 5,
                    maxLines: 20,
                    validator: (val) {
                      if(val!.isEmpty) {
                        return 'Teacher\'s instructions are required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15,),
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
                      if(subtopicNameController.text.isEmpty || descriptionController.text.isEmpty) {
                        showError = true;
                        setState(() {});
                      } else {
                        showError = false;
                        setState(() {});
                        createSubtopic(context, subtopicNameController.text, descriptionController.text, widget.topicId);
                        // nextScreenReplacement(context, const AddContent());
                      }
                    }, 'Save'),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
