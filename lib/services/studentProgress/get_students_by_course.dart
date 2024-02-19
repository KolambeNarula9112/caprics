import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<StudentBySectionIdModel>> getStudentsBySectionAndCourse(sectionId, courseId) async{
  List<StudentBySectionIdModel> students = [];
  APICalls apiCalls = APICalls(path: "${APIPath.getStudentBySectionId}/$sectionId/$courseId", body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('response of get student by section id: $sectionId // $courseId // ${response['students']}');
  if(response['students'].isNotEmpty) {
    students = List.from(response['students'][0]['assignedStudents']).map((e) => StudentBySectionIdModel.fromJson(e)).toList();
  }
  return students;
}

updateStudentsWithAssignedCourse(courseId, dueDate, teachersInstructions, studentUserId, isActive) async{
  var requestBody = {
    "courseId": courseId,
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