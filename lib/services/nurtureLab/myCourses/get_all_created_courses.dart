import 'package:caprics/models/createCourseModels/created_course_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

getAllCreatedCourses() async {
  APICalls apiCalls = APICalls(path: APIPath.getCreatedCourses);
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('response of fetch created courses ${response['courses']}');
  if(response['status'] == 'success') {
    List<CreatedCourseModel> createdCourses = List.from(response['courses'])
        .map((e) => CreatedCourseModel.fromJson(e))
        .toList();
    return createdCourses;
  } else {
    return 'failed';
  }
}