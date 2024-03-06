import 'package:caprics/models/viewPlannerModels/course_planner.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getAllCoursesViewPlanner() async {
  APICalls apiCalls = APICalls(path: APIPath.getAllCoursesViewPlanner);
  dynamic response = await apiCalls.getData(withHeader: true);
  if(response['success']) {
    List<CoursePlannerModel> coursePlanner = List<CoursePlannerModel>.from(response['data'].map((e) => CoursePlannerModel.fromJson(e))).toList();
    return coursePlanner;
  } else {
    return 'failed';
  }

}