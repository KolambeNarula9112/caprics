import 'package:caprics/models/viewPlannerModels/course_planner_by_course_id.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getPlannerByCourseId(id) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getViewPlannerByCourseId}/$id');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of get planner by course id $response');
  if (response['success']) {
    if(response['data'] !=null ) {
      List<CoursePlannerByCourseIdModel> coursePlannerByCourseId =
      List<CoursePlannerByCourseIdModel>.from(response['data']
          .map((e) => CoursePlannerByCourseIdModel.fromJson(e))).toList();
      coursePlannerByCourseId.removeWhere((element) => element.id == null);
      int i, j;
      for (i = 0; i < coursePlannerByCourseId.length; i++) {
        for (j = i+1; j < coursePlannerByCourseId.length; j++) {
          if (coursePlannerByCourseId[j].id!.compareTo(coursePlannerByCourseId[i].id!) < 1) {
            CoursePlannerByCourseIdModel temp = coursePlannerByCourseId[j];
            coursePlannerByCourseId[j] = coursePlannerByCourseId[i];
            coursePlannerByCourseId[i] = temp;

          }
        }
      }
      // debugPrint('response in model: $coursePlannerByCourseId');
      return coursePlannerByCourseId;
    } else {
      return response['msg'];
    }

  } else {
    return 'failed';
  }
}
