import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List> getTopics(courseId) async{
  List topics = [];
  APICalls apiCalls = APICalls(path: '${APIPath.getTopics}/$courseId');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of subjects: $response');
  if(response['status'] == 'success') {

  }
  // debugPrint('result of get subjects: $subjects');
  return topics;
}