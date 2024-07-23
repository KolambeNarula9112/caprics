import 'package:caprics/models/viewPlannerModels/activity_manager_by_course_id.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

Future getDailyActivitiesByCourseId(courseId) async{
  APICalls apiCalls = APICalls(path: '${APIPath.getDailyActivitiesByCourseId}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of getDailyActivitiesByCourseId: ${response['activityManager']}');
  if(response["status"] == "success") {
   // print('>>>>RESPONSE ${response.toString()}');
   // print('>>>>TOKEN ${Constants.accessTokenValue}');
   // print('>>>>APICALL ${apiCalls.path}');
    List<ActivityManager> activityManager = List.from(response["activityManager"]).map((e) => ActivityManager.fromJson(e)).toList();
   // debugPrint('response of getDailyActivitiesByCourseId: ${activityManager[1].toJson()}');
    return activityManager;
  } else {
    return false;
  }
}