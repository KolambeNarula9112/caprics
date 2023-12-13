import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

// Future  lessonPlanOverview(context) async{
//   APICalls apiCalls = APICalls(path: APIPath.getCourseOverview);
//   dynamic response = await apiCalls.getData(withHeader: true);
//   // debugPrint('response of lesson plan: $response');
//   if(response['status'] == 'success'){
//     List<CourseOverviewModel> courseOverview = List.from(response['courseOverview']).map((e) => CourseOverviewModel.fromJson(e)).toList();
//     return courseOverview;
//   }
//   else{
//     return 'error';
//   }
// }

Future lessonPlanOverview(context, courseId) async{
  debugPrint('###response');
  APICalls apiCalls = APICalls(path: '${APIPath.getCourseOverview}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('###response of lesson plan: $response');
  if(response['success'] == 'true'){
    debugPrint('###response of lesson plan: $response');
    List<CourseOverviewModel> courseOverview = List.from(response['courseOverview']).map((e) => CourseOverviewModel.fromJson(e)).toList();
    // response['courseOverview'].map((overview) => CourseOverviewModel.fromJson(overview)).toList();
    return courseOverview;
  }
  else{
    return 'error';
  }
}