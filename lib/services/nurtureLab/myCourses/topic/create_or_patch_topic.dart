import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topic/subtopic/subtopics_view.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/created_course_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_topics_by_course_provider.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

createOrPatchTopic(context, topicName, learningObjective, skillIdList, methodologyIdList, newCourse, topicId, isPatch) async {
  var createTopicJsonBody = {
    'learningObjective': QuillDeltaToHtmlConverter(learningObjective).convert(),
    'skills': skillIdList,
    'methodologies': methodologyIdList,
    'topicName': topicName,
    'courseId': newCourse.id
  };
  var path = isPatch? '${APIPath.updateTopic}/$topicId': APIPath.createTopic;
  debugPrint('request body of create topic: $createTopicJsonBody');
  APICalls apiCalls = APICalls(path: path, body: createTopicJsonBody);
  dynamic response;
  if(isPatch) {
    response = await apiCalls.patchData();
  } else {
    response = await apiCalls.postData(withHeader: true);
  }
  debugPrint('response of create topic: $response');
  if(response['status'] == 'success') {
    await Future.delayed(const Duration(seconds: 1));
    Provider.of<CreatedCourseProvider>(context, listen: false).getCreatedCourses();
    Provider.of<CourseProgressDetailsProvider>(context, listen: false).getProgressOfCourse();
    Provider.of<TopicsByCourseProvider>(context, listen: false).getTopicsByCourse(newCourse.id);
    isPatch?
    Navigator.pop(context):
    nextScreenReplacement(
        context,
        SubtopicsView(
            newCourse: newCourse,
            topicName: topicName,
            topicId: response['newTopic']['_id']
        ));
  } else {
    showSnackbar(context, 'Failed, please try again!');
  }
}