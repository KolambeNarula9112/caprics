import 'package:caprics/models/courseModels/subtopic.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/get_subtopics.dart';
import 'package:flutter/cupertino.dart';

class SubtopicsByTopicProvider extends ChangeNotifier {
  List<SubtopicModel> subtopics = [];
  List<SubtopicModel> get subtopicListGetter => subtopics;

  getSubtopicsByTopic(topicId) async{
    getSubtopics(topicId).then((value) {
      subtopics = value;
      notifyListeners();
    });
  }

}
