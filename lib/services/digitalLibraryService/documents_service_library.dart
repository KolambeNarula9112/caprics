import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future getDocuments() async {
  APICalls apiCalls = APICalls(path: APIPath.getDocument,body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('doucuments: ${response['content']}');
  if(response['status'] == 'success') {
    return response['content'];
  } else {
    return 'failed';
  }
}