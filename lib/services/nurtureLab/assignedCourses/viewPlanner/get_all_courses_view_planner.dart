import 'package:caprics/models/viewPlannerModels/course_planner.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getAllCoursesViewPlanner() async {
  APICalls apiCalls = APICalls(path: APIPath.getAllCoursesViewPlanner);
  dynamic response = await apiCalls.getData(withHeader: true);
  if(response['success']) {
    List<CoursePlannerModel> coursePlanner = List<CoursePlannerModel>.from(response['data'].map((e) => CoursePlannerModel.fromJson(e))).toList();
    int m, n;
    bool swapped;
    for (m = 0; m < coursePlanner.length - 1; m++) {
      swapped = false;
      for (n = 0; n < coursePlanner.length - m - 1; n++) {
        if ((coursePlanner[n].priorityOrder ?? double.maxFinite) > (coursePlanner[n + 1].priorityOrder ?? double.negativeInfinity)) {
          var temp = coursePlanner[n];
          coursePlanner[n] = coursePlanner[n+1];
          coursePlanner[n+1] = temp;
          swapped = true;
        }
      }
      if (swapped == false) {
        break;
      }
    }
    return coursePlanner;
  } else {
    return 'failed';
  }

}