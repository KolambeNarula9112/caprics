import 'package:caprics/models/viewPlannerModels/course_planner_update_progress.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getAllCoursePlannerUpdateProgress() async {
  APICalls apiCalls = APICalls(path: APIPath.getAllCoursePlannerUpdateProgress);
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('response of get planner update progress: $response');
  if(response['success']) {
    List<CoursePlannerUpdateProgressModel> coursePlannerUpdateProgressModel = List<CoursePlannerUpdateProgressModel>.from(response['data'].map((e) => CoursePlannerUpdateProgressModel.fromJson(e))).toList();
    debugPrint('response of get planner update progress: $coursePlannerUpdateProgressModel');
  }
}