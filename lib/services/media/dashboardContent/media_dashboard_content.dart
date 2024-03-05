import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:flutter/material.dart';

Future getMediaDashboardContent() async {
  APICalls apiCalls = APICalls(path: APIPath.getMediaDashboardContent);
  dynamic response = await apiCalls.getData(withHeader: true);
  dynamic returnResponse = [];
  debugPrint('response for return $returnResponse');
  debugPrint('response for return $response');
  bool gradeFound = false, subjectFound = false;
  getGrades().then(( value) {
    for(var item in response['content']) {
      gradeFound = false; subjectFound = false;
      if(item['classId'] != null || item['subjectId'] != null) {
        continue;
      }
      for(var grade in value) {
        if(item['classId'] != null) {
          if(grade.gradeId == item['classId']['_id']) {
            gradeFound = true;
          }
        }
        for(var subject in grade.sections) {
          if(item['subjectId']['_id'] != null) {
            if(item['subjectId']['_id'] == subject.subject?.subjectId) {
              subjectFound = true;
              break;
            }
          }
        }
        if(gradeFound && subjectFound) {
          returnResponse.add(item);
          break;
        }
      }
    }
  });
  response['content'] = returnResponse;

  debugPrint('response of get api: $response');
  return response;
}