import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<StudentByCourseModel>> getStudentsByCourse(courseId) async{
  List<StudentByCourseModel> students = [];
  APICalls apiCalls = APICalls(path: "${APIPath.getStudentByCourse}?courseId=656ec8e1a6112bf4b2217690", body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of get student by course: $courseId // ${response['data']}');
  students = List.from(response['data']).map((e) => StudentByCourseModel.fromJson(e)).toList();
  response['data'];
  return students;
}

updateStudentsWithAssignedCourse(courseId, dueDate, teachersInstructions, studentUserId, isActive) async{
  var requestBody = {
    "courseId": '656ec8e1a6112bf4b2217690',
    "dueDate": dueDate,
    "teacherInstruction": teachersInstructions,
    "studentUserId": studentUserId,
    "isActive": isActive
  };
  debugPrint('body### $requestBody');
  APICalls apiCalls = APICalls(path: APIPath.updateStudentByCourseAssigned, body: requestBody);
  dynamic response = await apiCalls.putData(withHeader: true);
  debugPrint('response of update $response');
  return response['status'];
}