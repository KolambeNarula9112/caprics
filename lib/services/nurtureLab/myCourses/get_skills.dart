import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List> getSkills() async{
  List skills = [];
  APICalls apiCalls = APICalls(path: APIPath.getSkills);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of skills: $response');
  if(response['status'] == 'success') {
    for(var skill in response['skills']) {
      skills.add([skill['name'], skill['_id']]);
    }
  }
  debugPrint('result of get skills: $skills');
  return skills;
}