import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

Future getGrades(context, currentBranchId) async{
  APICalls apiCalls = APICalls(path: '${APIPath.getGrades}${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('get grades response: $response');
  // debugPrint('get grades response: $currentBranchId');
  List<GradeModel> gradesList = List.from(response['grades']).map((e) => GradeModel.fromJson(e)).toList();
  gradesList.removeWhere((element) => element.branchId != currentBranchId);
  return gradesList;
}