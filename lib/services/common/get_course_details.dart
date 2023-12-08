import 'package:flutter/cupertino.dart';

import '../../utility/constants.dart';
import '../api/api_calls.dart';
import '../api/api_path.dart';

getCourseDetails(context, String courseid) async {
  APICalls apiCalls = APICalls(path: '${APIPath.courseDetails}$courseid');
  dynamic response = await apiCalls.getData(withHeader: true);
  debugPrint('categories: ${APIPath.courseDetails}$courseid');
  // return allBranches;
}
