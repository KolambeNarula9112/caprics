import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_subtopics_by_topic_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_topics_by_course_provider.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

deleteTopic(context, courseId, topicId) async{
  debugPrint('inside delete topic: $courseId/$topicId');
  APICalls apiCalls = APICalls(path: '${APIPath.deleteTopic}/$topicId', body: {});
  dynamic response = await apiCalls.deleteData(withHeader: true);
  debugPrint('response of delete topic: $response');
  if(response['status'] == 'success') {
    Provider.of<TopicsByCourseProvider>(context, listen: false).getTopicsByCourse(courseId);
  } else {
    showSnackbar(context, 'failed!');
  }
}