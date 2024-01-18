import 'package:caprics/screens/nurtureLab/myCourses/createCourse/subtopics_view.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/get_topics_by_course_provider.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

createTopic(context, topicName, learningObjective, skillIdList, methodologyIdList, newCourse) async {
  var createTopicJsonBody = {
    'learningObjective': QuillDeltaToHtmlConverter(learningObjective).convert(),
    'skills': skillIdList,
    'methodologies': methodologyIdList,
    'topicName': topicName,
    'courseId': newCourse.id
  };

  debugPrint('request body of create topic: $createTopicJsonBody');
  APICalls apiCalls = APICalls(path: APIPath.createTopic, body: createTopicJsonBody);
  dynamic response = await apiCalls.postData(withHeader: true);
  debugPrint('response of create topic: $response');
  if(response['status'] == 'success') {
    Provider.of<TopicsByCourseProvider>(context, listen: false).getTopicsByCourse(newCourse.id);
    nextScreenReplacement(
        context,
        SubtopicsView(
            newCourse: newCourse,
            topicName: topicName,
            topicId: response['newTopic']['_id']
        ));
  } else {
    showSnackbar(context, 'Topic creation failed, please try again!');
  }
}