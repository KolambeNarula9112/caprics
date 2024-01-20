import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<dynamic> getTopicDetails(courseId, topicId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getTopicDetails}/$courseId/$topicId');
  dynamic response = await apiCalls.getData(withHeader: true);
  if(response["status"] == "success") {
    debugPrint('response of get topic $response');
    return response;
  } else {
    return 'error';
  }
}