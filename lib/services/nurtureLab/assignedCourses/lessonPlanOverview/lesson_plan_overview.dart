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
  // Future.wait(futures)


  APICalls apiCalls = APICalls(path: '${APIPath.getCourseOverview}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('###response of lesson plan: ${response['success']}');
  if(response['success']) {
    // debugPrint('###response of lesson plan: $response');
    List<CourseOverviewModel> courseOverview = List.from(response['courseOverview']).map((e) => CourseOverviewModel.fromJson(e)).toList();
    debugPrint('@@@1length of overview: ${courseOverview.length}');
    // response['courseOverview'].map((overview) => CourseOverviewModel.fromJson(overview)).toList();
    if(courseOverview.isNotEmpty) {
      return courseOverview[0];
    }
    return 'empty';
  }
  else{
    return 'error';
  }
}