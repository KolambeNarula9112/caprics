import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

getGrades(context, userID) async{
  APICalls apiCalls = APICalls(path: '${APIPath.getGrades}$userID', body: {});
}