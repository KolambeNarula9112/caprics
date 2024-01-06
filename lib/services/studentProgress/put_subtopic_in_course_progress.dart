import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

putSubtopicInCourseProgress(subtopicId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.markSubtopicViewed}/$subtopicId', body: {});
  dynamic response = await apiCalls.putData(withHeader: true,);
  // debugPrint('response of add subtopic progress: $response');
}