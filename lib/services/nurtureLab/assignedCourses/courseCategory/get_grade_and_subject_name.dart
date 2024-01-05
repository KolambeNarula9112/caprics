///************************************** NOT IN USE ****************************************//////////////////////

// import 'package:caprics/models/gradeModels/grade.dart';
// import 'package:caprics/services/api/api_calls.dart';
// import 'package:caprics/services/api/api_path.dart';
// import 'package:caprics/utility/constants.dart';
// import 'package:flutter/material.dart';
//
// getGradeAndSubjectName(context, gradeId, subjectId) async{
//   List gradeAndSubjectName = ['GRADE_NAME', 'SUBJECT_NAME'];
//   APICalls apiCalls = APICalls(path: '${APIPath.getGrades}${Constants.userIdValue}');
//   dynamic response = await apiCalls.getData(withHeader: true);
//   List<GradeModel> gradesList = List.from(response['grades']).map((e) => GradeModel.fromJson(e)).toList();
//   debugPrint('enter 1');
//   gradesList.forEach((grade) {
//     debugPrint('enter 2');
//     if(grade.gradeId == gradeId){
//       debugPrint('enter 3');
//       gradeAndSubjectName[0] =(grade.gradeName);
//       for(int j=0; j<grade.sections.length; j++){
//         if(grade.sections[j].subjectId.id == subjectId){
//           debugPrint('enter 4');
//           gradeAndSubjectName[1] = grade.sections[j].subjectId.name;
//           debugPrint('exit 4');
//         }
//       }
//       debugPrint('exit 3');
//     }
//     debugPrint('exit 2');
//   });
//   gradesList.map((grade) {
//
//   });
//   debugPrint('exit 1 ${gradeAndSubjectName[0]}');
//   return gradeAndSubjectName;
// }