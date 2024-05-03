import 'package:caprics/utility/constants.dart';
import 'package:flutter/cupertino.dart';

import '../../../api/api_calls.dart';
import '../../../api/api_path.dart';

createStaffProgress(String sectionId, String? courseId, String? topicId,
    String? subtopicId, String completeStatus, {reason = ''}) async {
  var createStaffProgressBody = {
    "sectionId": sectionId,
    "completeStatus": completeStatus,
    "staffId": Constants.userIdValue
  };
  if (reason != '') createStaffProgressBody['reason'] = reason;
  if (courseId != null) createStaffProgressBody['courseId'] = courseId;
  if (topicId != null) createStaffProgressBody['topicId'] = topicId;
  if (subtopicId != null) createStaffProgressBody['subtopicId'] = subtopicId;

  debugPrint("$createStaffProgressBody");

  APICalls apiCalls = APICalls(
      path: APIPath.createStaffProgress, body: createStaffProgressBody);
  dynamic response = await apiCalls.postData(withHeader: true);
  // debugPrint('response of create staff progress: $response');
  if (response['message'] == 'staff Course Progress Created') {
    // debugPrint('here in c');
    return 'true';
  } else {
    // showSnackbar(context, response['message']);
    return response['message'];
  }
}
