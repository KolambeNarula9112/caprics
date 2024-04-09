import 'package:caprics/models/courseModels/topic.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<TopicModel>> getTopics(courseId) async {
  List<TopicModel> topics = [];
  APICalls apiCalls = APICalls(path: '${APIPath.getTopicDetails}/$courseId');
  var response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of get topics for course: $response');
  if(response['status'] == 'success') {
    topics = List.from(response['topics']).map((e) => TopicModel.fromJson(e)).toList();
  }
  return topics;
}