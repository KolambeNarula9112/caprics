import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_content.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/subtopics_view.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/get_subtopics_by_topic_provider.dart';
import 'package:caprics/stateManagementProviders/get_topics_by_course_provider.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

createSubtopic(context, subtopicName, description, topicId) async {
  var createSubtopicJsonBody = {
    "name": subtopicName,
    "description": description,
    "topicId": topicId
  };

  debugPrint('request body of create subtopic: $createSubtopicJsonBody');
  APICalls apiCalls = APICalls(path: APIPath.createSubtopic, body: createSubtopicJsonBody);
  dynamic response = await apiCalls.postData(withHeader: true);
  debugPrint('response of create subtopic: $response');
  if(response['status'] == 'success') {
    Provider.of<SubtopicsByTopicProvider>(context, listen: false).getSubtopicsByTopic(topicId);
    nextScreenReplacement(
        context,
        const AddContent());
  } else {
    showSnackbar(context, 'Subtopic creation failed, please try again!');
  }
}