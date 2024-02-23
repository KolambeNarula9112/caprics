import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_subtopics_by_topic_provider.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

deleteSubtopic(context, topicId, subtopicId) async{
  debugPrint('inside delete subtopic: $topicId/$subtopicId');
  APICalls apiCalls = APICalls(path: '${APIPath.deleteSubtopic}/$subtopicId', body: {});
  dynamic response = await apiCalls.deleteData(withHeader: true);
  debugPrint('response of delete subtopic: $response');
  if(response['status'] == 'success') {
    Provider.of<SubtopicsByTopicProvider>(context, listen: false).getSubtopicsByTopic(topicId);
  } else {
    showSnackbar(context, 'failed!');
  }
}