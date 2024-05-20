import 'package:caprics/models/questionManagementModels/topics_and_concepts_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<List<TopicsAndConceptsModel>> getTopicsAndConcepts() async {
  APICalls apiCalls = APICalls(path: APIPath.getTopics);
  dynamic response = await apiCalls.getData(withHeader: true);
  List<TopicsAndConceptsModel> topicsAndConcepts = [];
  if(response["status"] == "success") {
    topicsAndConcepts = List.from(response['questionTopic']).map((e) => TopicsAndConceptsModel.fromJson(e)).toList();
  }
  return topicsAndConcepts;
}