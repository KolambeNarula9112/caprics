import 'package:caprics/utility/constants.dart';
import 'package:flutter/cupertino.dart';

import '../../../api/api_calls.dart';
import '../../../api/api_path.dart';

deleteStaffProgress(String sectionId, String? courseId, String? topicId,
    String? subtopicId) async {
  var deleteStaffProgress = {
    "sectionId": sectionId,
    "staffId": Constants.userIdValue
  };

  if (courseId != null) deleteStaffProgress['courseId'] = courseId;
  if (topicId != null) deleteStaffProgress['topicId'] = topicId;
  if (subtopicId != null) deleteStaffProgress['subtopicId'] = subtopicId;

  debugPrint("$deleteStaffProgress");

  APICalls apiCalls =
      APICalls(path: APIPath.deleteStaffProgress, body: deleteStaffProgress);
  dynamic response = await apiCalls.deleteData(withHeader: true);
  // debugPrint('response of delete staff progress: $response');
  if (response['success']) {
    debugPrint('here in d');
    return 'true';
  } else {
    // showSnackbar(context, response['message']);
    return response['message'];
  }
}
