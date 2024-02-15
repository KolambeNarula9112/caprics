import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topic/topics_view.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/created_course_provider.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:convert' as convert;

import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

createCourse(context, courseDetails) async{

  // debugPrint('123 ${(courseDetails)}');
  // debugPrint('123 ${convert.jsonEncode(courseDetails['knowledgeGained'])}');
  // debugPrint('123 ${convert.jsonDecode(convert.jsonEncode(courseDetails['knowledgeGained']))}');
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
    'outcome': QuillDeltaToHtmlConverter(courseDetails['outcome']).convert(),
    'knowledgeGained': convert.jsonEncode(courseDetails['knowledgeGained']),
  };
  // debugPrint('post body:${courseDetails['knowledgeGained']} $createCourseJsonBody');

  APICalls apiCalls = APICalls(path: APIPath.createCourse, file: courseDetails['thumbnail']);
  dynamic response = await apiCalls.multipartPostData(withHeader: true, multipartBody: createCourseJsonBody);
  // debugPrint('response of create course: $response');
  if(response['status'] == 'success') {
    Provider.of<CreatedCourseProvider>(context, listen: false).getCreatedCourses();
    NewCourseModel newCourse = NewCourseModel.fromJson(response['newCourse']);
    nextScreenReplacement(context, TopicsView(newCourse: newCourse));
  } else {
    showSnackbar(context, 'Course creation failed, please try again!');
  }
}