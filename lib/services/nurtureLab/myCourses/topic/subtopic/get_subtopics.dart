import 'package:caprics/models/courseModels/subtopic.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<SubtopicModel>> getSubtopics(topicId) async {
  List<SubtopicModel> subtopics = [];
  APICalls apiCalls = APICalls(path: '${APIPath.getSubtopicsForTopic}/$topicId');
  var response = await apiCalls.getData(withHeader: true);
  debugPrint('response of get subtopics for topics: $response');
  if(response['status'] == 'success') {
    subtopics = List.from(response['SubTopics']).map((e) => SubtopicModel.fromJson(e)).toList();
  }
  return subtopics;
}