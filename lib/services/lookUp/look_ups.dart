import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future getDifficultyLevel() async {
  APICalls apiCalls = APICalls(path: APIPath.getDifficultyLevelLookups);
  dynamic response = await apiCalls.getData(withHeader: true);
  List difficultyLevelLookUps = [];
  try{
    if(response['status'] == 'success') {
      for(int i=0; i<response['lookupTypes'][0]['lookupValues'].length; i++) {
        difficultyLevelLookUps.add([response['lookupTypes'][0]['lookupValues'][i]['code'],
          response['lookupTypes'][0]['lookupValues'][i]['_id']]);
      }
    }
  } catch (e) {
    throw Exception(e);
  }
  return difficultyLevelLookUps;
}

Future getQuestionForm() async {
  APICalls apiCalls = APICalls(path: APIPath.getQuestionFormLookups);
  dynamic response = await apiCalls.getData(withHeader: true);
  List questionFormLookUps = [];
  try{
    if(response['status'] == 'success') {
      for(int i=0; i<response['lookupTypes'][0]['lookupValues'].length; i++) {
        questionFormLookUps.add([response['lookupTypes'][0]['lookupValues'][i]['code'],
          response['lookupTypes'][0]['lookupValues'][i]['_id']]);
      }
    }
  } catch (e) {
    throw Exception(e);
  }
  return questionFormLookUps;
}

Future getQuestionScore() async {
  APICalls apiCalls = APICalls(path: APIPath.getQuestionScoreLookups);
  dynamic response = await apiCalls.getData(withHeader: true);
  List questionScoreLookUps = [];
  try{
    if(response['status'] == 'success') {
      for(int i=0; i<response['lookupTypes'][0]['lookupValues'].length; i++) {
        questionScoreLookUps.add([response['lookupTypes'][0]['lookupValues'][i]['code'],
          response['lookupTypes'][0]['lookupValues'][i]['_id']]);
      }
    }
  } catch (e) {
    throw Exception(e);
  }
  return questionScoreLookUps;
}