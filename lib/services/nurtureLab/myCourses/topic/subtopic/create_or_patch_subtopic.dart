import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topic/subtopic/content/add_tabs.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/created_course_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_subtopics_by_topic_provider.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

createOrPatchSubtopic(context, subtopicName, description, topicId, isPatch, subtopicId) async {
  var createOrPatchSubtopicJsonBody = {
    "name": subtopicName,
    "description": description,
    "topicId": topicId
  };

  debugPrint('request body of create subtopic: $createOrPatchSubtopicJsonBody');
  var path = isPatch? '${APIPath.updateSubtopic}/$subtopicId' :APIPath.createSubtopic;
  APICalls apiCalls = APICalls(path: path, body: createOrPatchSubtopicJsonBody);
  dynamic response;
  if(isPatch) {
    response = await apiCalls.patchData(withHeader: true);
  } else {
    response = await apiCalls.postData(withHeader: true);
  }
  debugPrint('response of create subtopic: $response');
  if(response['status'] == 'success') {
    await Future.delayed(const Duration(seconds: 1));
    Provider.of<CreatedCourseProvider>(context, listen: false).getCreatedCourses();
    Provider.of<SubtopicsByTopicProvider>(context, listen: false).getSubtopicsByTopic(topicId);
    Provider.of<CourseProgressDetailsProvider>(context, listen: false).getProgressOfCourse();
    isPatch?
    Navigator.pop(context):
    nextScreenReplacement(
        context,
        AddTabs(subtopicId: response['newSubTopic']['_id'], subtopicName: subtopicName,));
  } else {
    showSnackbar(context, 'Failed, please try again!');
  }
}