import 'package:caprics/models/subject_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<SubjectModel>> getSubjects() async{
  List<SubjectModel> subjects = [];
  APICalls apiCalls = APICalls(path: APIPath.getSubjects);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of subjects: $response');
  if(response['status'] == 'success') {
    subjects =
        List.from(response['subjects']).map((e) => SubjectModel.fromJson(e)).toList();
  }
  // debugPrint('result of get subjects: $subjects');
  return subjects;
}