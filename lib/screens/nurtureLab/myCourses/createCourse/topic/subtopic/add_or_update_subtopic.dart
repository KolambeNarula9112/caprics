import 'package:caprics/colors/colors.dart';
import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/create_or_patch_subtopic.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/get_subtopic_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:caprics/widgets/text_style_widgets.dart';

class AddOrUpdateSubtopic extends StatefulWidget {
  final NewCourseModel newCourse;
  final String subtopicId;
  final String topicId;
  final bool isPatch;
  const AddOrUpdateSubtopic(this.newCourse, this.topicId, {super.key, this.isPatch = false, this.subtopicId = ''});

  @override
  State<AddOrUpdateSubtopic> createState() => _AddOrUpdateSubtopicState();
}

class _AddOrUpdateSubtopicState extends State<AddOrUpdateSubtopic> {
  final schoolData = DummyData.dummySchool;
  late final TextEditingController subtopicNameController;
  late final TextEditingController descriptionController;
  late final NewCourseModel newCourse;
  String gradeName = '_', subjectName = '_';
  bool showError = false, isDataFetched = false;

  @override
  void initState() {
    super.initState();
    newCourse = widget.newCourse;
    getGrades().then((value) {
      for(GradeModel grade in value) {
        if(grade.gradeId == newCourse.classId){
          gradeName = grade.gradeName;
          break;
        }
      }
      // debugPrint('value: $value // ${Constants.currentBranchId}');
      setState(() {});
    });
    getMasterSubjects().then((value) {
      for(var subject in value) {
        if(subject.id == newCourse.subjectId){
          subjectName = subject.name!;
          break;
        }
      }
    });
    if(!widget.isPatch) {
      isDataFetched = true;
      setState(() {});
    }
    if(widget.isPatch) {
      getSubtopicDetails(widget.subtopicId).then((value) {
        if(value != 'error') {
          subtopicNameController = TextEditingController(text: value['subTopic']['name']);
          descriptionController = TextEditingController(text: value['subTopic']['description']);
        } else {
          Navigator.pop(context);
          showSnackbar(context, 'Edit failed, please try again!');
        }
        isDataFetched = true;
        setState(() {});
      });
    } else {
      subtopicNameController = TextEditingController();
      descriptionController = TextEditingController();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: isDataFetched?
      CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, widget.isPatch? 'Update Sub-Topic' : 'Add Sub-Topic'),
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 100,
                            height: 90,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                ((newCourse.fileName ?? '').contains('s3') && newCourse.fileName != null)?
                                newCourse.fileName!:
                                Constants.capricsUploadsAPI + (newCourse.fileName ?? ''),
                                fit: BoxFit.cover,
                              ),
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
                                  // Text(schoolData[0]['description']!, softWrap: true, maxLines: 2, style: setTextStyle(10, FontWeight.w400), overflow: TextOverflow.ellipsis,)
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
                  ),
                  const SizedBox(height: 15,),
                  Visibility(
                    visible: showError,
                    child: Text(
                      'Subtopic name is required!',
                      style: setTextStyle(12, FontWeight.normal, const Color.fromRGBO(240, 41, 41, 1)),
                    ),
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton(() {
                      if(subtopicNameController.text.isEmpty) {
                        showError = true;
                        setState(() {});
                      } else {
                        showError = false;
                        setState(() {});
                        createOrPatchSubtopic(context, subtopicNameController.text, descriptionController.text, widget.topicId, widget.isPatch, widget.subtopicId);
                        // nextScreenReplacement(context, const AddContent());
                      }
                    }, 'Save'),
                  ),
                ],
              ),
            ),
          )
        ],
      ):
      Center(child: CircularProgressIndicator(color: appColorYellow)),
    );
  }
}
