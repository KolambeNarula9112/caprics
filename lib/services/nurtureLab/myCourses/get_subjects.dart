import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List> getSubjects() async{
  List subjects = [];
  APICalls apiCalls = APICalls(path: APIPath.getSubjects);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of subjects: $response');
  if(response['status'] == 'success') {
    for(var subject in response['subjects']) {
      subjects.add([subject['name'], subject['_id']]);
    }
  }
  // debugPrint('result of get subjects: $subjects');
  return subjects;
}