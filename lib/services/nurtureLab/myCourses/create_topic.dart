import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

createTopic(topicName, learningObjective, skillIdList, methodologyIdList, courseId) async {
  var createTopicJsonBody = {
    'learningObjective': QuillDeltaToHtmlConverter(learningObjective).convert(),
    'skills': skillIdList,
    'methodologies': methodologyIdList,
    'topicName': topicName,
    'courseId': courseId
  };
}