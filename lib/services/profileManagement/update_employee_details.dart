import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

const constantPath = 'staff/updateByUserId';
updateEmployeeDetails(context,id,jsonUpdateData, {path = constantPath}) async {
  // var jsonUpdateAboutMe = {
  //   'aboutMe': aboutMe
  // };
  
  APICalls apiCalls = APICalls(path: '$path/$id',body:jsonUpdateData );
  dynamic response = await apiCalls.putData(withHeader: true);
  //print(('updateME@@ ${response}'));
  if(response["status"] == "success") {
  return response;

  } else {
  return 'failed';
  }
}


// updateQualificatinsDetails(context,id,jsonUpdateData) async {
//   // var jsonUpdateAboutMe = {
//   //   'aboutMe': aboutMe
//   // };
//
//   APICalls apiCalls = APICalls(path: '${APIPath.updateAboutMe}/$id',body:jsonUpdateData );
//   dynamic response = await apiCalls.putData(withHeader: true);
//   //print(('updateME@@ ${response}'));
//   if(response["status"] == "success") {
//     return response;
//
//   } else {
//     return 'failed';
//   }
// }