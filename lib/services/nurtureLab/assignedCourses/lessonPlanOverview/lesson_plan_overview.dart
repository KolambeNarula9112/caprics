import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future lessonPlanOverview(context, courseId) async{
  APICalls apiCalls = APICalls(path: '${APIPath.getCourseOverview}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('###response of lesson plan: ${response}');
  if(response['success']) {
    List<CourseOverviewModel> courseOverview = List.from(response['courseOverview']).map((e) => CourseOverviewModel.fromJson(e)).toList();
    if(courseOverview.isNotEmpty) {
      (courseOverview[0].topicLevel ?? []).removeWhere((element) => (element.categories ?? []).isEmpty) ;
      return courseOverview[0];
    }
    return 'empty';
  }
  else{
    return 'error';
  }
}