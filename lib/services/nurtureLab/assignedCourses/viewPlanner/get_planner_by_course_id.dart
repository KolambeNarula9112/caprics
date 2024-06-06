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
      // for(var weekData in coursePlannerByCourseId) {
      //   int m, n;
      //   bool swapped = false;
      //   for(m =0; m< (weekData.details ?? []).length-1; m++) {
      //     swapped = false;
      //     for(n=0; n<(weekData.details ?? []).length-m-1; n++) {
      //       debugPrint('111123121221111111 ${weekData.details![n].topic!.topicOrder}');
      //       if (weekData.details![n].topic!.topicOrder > weekData.details![n+1].topic!.topicOrder) {
      //         Details tempTopic = weekData.details![n];
      //         weekData.details![n] = weekData.details![n+1];
      //         weekData.details![n+1] = tempTopic;
      //         swapped = true;
      //       }
      //     }
      //     if(!swapped) {
      //       break;
      //     }
      //   }
      //
      // }
      //
      // debugPrint('response in model: $coursePlannerByCourseId');
      return coursePlannerByCourseId;
    } else {
      return response['msg'];
    }

  } else {
    return 'failed';
  }
}
