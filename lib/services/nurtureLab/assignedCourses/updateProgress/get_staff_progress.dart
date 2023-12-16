import 'package:caprics/utility/constants.dart';
import 'package:flutter/cupertino.dart';

import '../../../api/api_calls.dart';
import '../../../api/api_path.dart';

getStaffProgress() async {
  // var createStaffProgressBody = {
  //   "sectionId": sectionId,
  //   "completeStatus": completeStatus,
  //   "staffId": Constants.userIdValue
  // };

  // if (courseId != null) createStaffProgressBody['courseId'] = courseId;
  // if (topicId != null) createStaffProgressBody['topicId'] = topicId;
  // if (subtopicId != null) createStaffProgressBody['subtopicId'] = subtopicId;

  // debugPrint("$createStaffProgressBody");

  APICalls apiCalls = APICalls(
      path: "${APIPath.getStaffProgress}?staffId=${Constants.userIdValue}",
      body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('response of get staff progress: $response');
  // if (response['status'] == 'success') {
  return response['data'];
  // } else {
  //   // showSnackbar(context, response['message']);
  //   return response['message'];
  // }
}
