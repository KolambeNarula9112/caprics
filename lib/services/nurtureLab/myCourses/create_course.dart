import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topic/topics_view.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/created_course_provider.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:convert' as convert;

import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

createCourse(context, courseDetails, isEdit, courseId) async{

  Map<String, String> createCourseJsonBody = {
    'classId': courseDetails['classId'],
    'subjectId': courseDetails['subjectId'],
    'name': courseDetails['courseName'],
    'modeOfDelivery': courseDetails['modeOfDelivery'],
    'language': courseDetails['language'],
    'level': courseDetails['level'],
    'courseCategoryId': courseDetails['categoryId'],
    'versionId': courseDetails['versionId'],
    'boardId': courseDetails['boardId'],
    'accessibility': courseDetails['accessibility'],
    'durationValue': courseDetails['durationValue'],
    'durationUnit': courseDetails['durationUnit'],
    'knowledgeGained': convert.jsonEncode(courseDetails['knowledgeGained']),
  };
  if(courseDetails['outcome'] != null){
    createCourseJsonBody.addAll({
      'outcome': QuillDeltaToHtmlConverter(courseDetails['outcome']).convert(),
    });
  }
  // debugPrint('post body: $createCourseJsonBody');
  APICalls apiCalls;
  dynamic response;
  if(isEdit) {
    if(courseDetails['thumbnail'] != null) {
      apiCalls = APICalls(path: '${APIPath.updateCourse}/$courseId', file: courseDetails['thumbnail']);
    } else {
      apiCalls = APICalls(path: '${APIPath.updateCourse}/$courseId');
    }
  } else {
    apiCalls = APICalls(path: APIPath.createCourse,  file: courseDetails['thumbnail']);
  }

  if(isEdit) {
    response = await apiCalls.multipartPatchData(withHeader: true, multipartBody: createCourseJsonBody);
  } else {
    response = await apiCalls.multipartPostData(withHeader: true, multipartBody: createCourseJsonBody);
  }
  // debugPrint('response of create course: $response');
  if(response['status'] == 'success') {
    Provider.of<CreatedCourseProvider>(context, listen: false).getCreatedCourses();
    NewCourseModel newCourse;

    if(!isEdit) {
       newCourse = NewCourseModel.fromJson(response['newCourse']);
    } else {
      newCourse = NewCourseModel.fromJson(response['updatedCourse']);
    }
    nextScreenReplacement(context, TopicsView(newCourse: newCourse));

  } else {
    if(isEdit) {
      showSnackbar(context, 'Course update failed, please try again!');
    } else {
      showSnackbar(context, 'Course creation failed, please try again!');
    }
  }
}