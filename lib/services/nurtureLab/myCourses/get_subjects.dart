import 'package:caprics/models/subjectModels/master_subject_model.dart';
import 'package:caprics/models/subjectModels/school_admin_subject_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

Future<List<MasterSubjectModel>> getMasterSubjects() async{
  List<MasterSubjectModel> subjects = [];
  APICalls apiCalls = APICalls(path: APIPath.getMasterSubjects);
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of subjects: $response');
  if(response['status'] == 'success') {
    subjects =
        List.from(response['subjects']).map((e) => MasterSubjectModel.fromJson(e)).toList();
  }
  // debugPrint('result of get subjects: $subjects');
  return subjects;
}

Future<List<SchoolAdminSubjectModel>> getSchoolAdminSubjectsByBranchId() async {
  List<SchoolAdminSubjectModel> subjects =[];
  APICalls apiCalls = APICalls(path: '${APIPath.getSchoolAdminSubjects}${Constants.currentBranchId}');
  dynamic response = await apiCalls.getData(withHeader: true);
  if(response['status'] == 'success') {
    subjects = List.from(response['sections']).map((e) => SchoolAdminSubjectModel.fromJson(e)).toList();
  }
  return subjects;
}
