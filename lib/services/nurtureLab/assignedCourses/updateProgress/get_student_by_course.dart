import 'package:caprics/utility/constants.dart';
import 'package:flutter/cupertino.dart';

import '../../../api/api_calls.dart';
import '../../../api/api_path.dart';

getStudentByCourse(String courseid) async {
  APICalls apiCalls = APICalls(
      path: "${APIPath.getStudentByCourse}?courseId=$courseid", body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('response of get student by course: $response');
  // if (response['status'] == 'success') {
  return response['data'];
  // } else {
  //   // showSnackbar(context, response['message']);
  //   return response['message'];
  // }
}
