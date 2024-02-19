import 'package:caprics/services/api/api_calls.dart';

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



updateEmployeeDetailsWithListImage(context,id,jsonUpdateData, {path = constantPath , filePath}) async {

  APICalls apiCalls = APICalls(path: '$path/$id', listFile: filePath);
  dynamic response = await apiCalls.multipartPutListData(withHeader: true, multipartBody: jsonUpdateData);
  if(response["status"] == "success") {
    return response;
  } else {
    return 'failed';
  }
}

updateDetailsWithImage(context,id,jsonUpdateData, {path = constantPath , filePath}) async {

  APICalls apiCalls = APICalls(path: '$path/$id', file: filePath);
  dynamic response = await apiCalls.multipartPutData(withHeader: true, multipartBody: jsonUpdateData);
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