import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<StudentByCourseModel>> getStudentsByCourse(courseId) async{
  List<StudentByCourseModel> students = [];
  APICalls apiCalls = APICalls(path: "${APIPath.getStudentByCourse}?courseId=$courseId", body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('response of get student by course: $courseId // $response');
  return students;
}