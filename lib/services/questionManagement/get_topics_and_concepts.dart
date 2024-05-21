import 'package:caprics/models/questionManagementModels/topics_and_concepts_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<List<TopicModel>> getTopicsAndConcepts() async {
  APICalls apiCalls = APICalls(path: APIPath.getTopics);
  dynamic response = await apiCalls.getData(withHeader: true);
  List<TopicModel> topicsAndConcepts = [];
  if(response["status"] == "success") {
    topicsAndConcepts = List.from(response['questionTopic']).map((e) => TopicModel.fromJson(e)).toList();
  }
  return topicsAndConcepts;
}