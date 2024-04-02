import 'package:caprics/services/api/api_calls.dart';

const constantPath = 'staff/updateByUserId';
const imageFile = 'file';

updateEmployeeDetails(context,id,jsonUpdateData, {path = constantPath}) async {
  APICalls apiCalls = APICalls(path: '$path/$id',body:jsonUpdateData );
  dynamic response = await apiCalls.putData(withHeader: true);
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

updateDetailsWithImage(context,id,jsonUpdateData, {path = constantPath , filePath,imageFile = imageFile}) async {

  APICalls apiCalls = APICalls(path: '$path/$id', file: filePath);
  dynamic response = await apiCalls.multipartPutData(withHeader: true, fileImage: imageFile, multipartBody: jsonUpdateData);
  if(response["status"] == "success") {
    return response;
  } else {
    return 'failed';
  }
}