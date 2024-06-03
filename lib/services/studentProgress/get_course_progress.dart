import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<CourseProgressModel> getCourseProgress(courseId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getCourseProgress}/$courseId');
  try {
    dynamic response = await apiCalls.getData(withHeader: true);
    // debugPrint('response of course progress: ${response['courseProgress'].length}');
    CourseProgressModel courseProgress = CourseProgressModel.fromJson(response);
    return courseProgress;
  } catch (e) {
    throw Exception(e);
  }
}