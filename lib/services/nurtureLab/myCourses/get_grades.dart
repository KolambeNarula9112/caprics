import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

Future<List<GradeModel>> getGrades() async {
  APICalls apiCalls =
      APICalls(path: '${APIPath.getGrades}/${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('get grades path: ${APIPath.getGrades}${Constants.userIdValue}');
  // debugPrint('get grades response: $response');
  List<GradeModel> gradesList =
      List.from(response['grades']).map((e) => GradeModel.fromJson(e)).toList();
  // debugPrint('get grades: $gradesList');
  // gradesList.removeWhere((element) {
  //   for(var id in element.branchId) {
  //     if(id == Constants.currentBranchId) {
  //       return false;
  //     }
  //   }
  //   return true;
  // });
  // debugPrint('get grades: $gradesList');
  return gradesList;
}
