import 'package:caprics/models/courseModels/topic.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_topics.dart';
import 'package:flutter/cupertino.dart';

class TopicsByCourseProvider extends ChangeNotifier {
  List<TopicModel> topics = [];
  List<TopicModel> get topicListGetter => topics;

  getTopicsByCourse(courseId) async{
    getTopics(courseId).then((value) {
      topics = value;
      notifyListeners();
    });
  }

}
