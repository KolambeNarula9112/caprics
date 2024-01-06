import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<CourseProgressModel> getCourseProgress(courseId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getCourseProgress}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of course progress: ${response['courseProgress'].length}');
  CourseProgressModel courseProgress = CourseProgressModel.fromJson(response);
  return courseProgress;
}