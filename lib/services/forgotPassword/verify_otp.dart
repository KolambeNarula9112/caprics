import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/cupertino.dart';

verifyOTP(context, email, otp) async{
  var verifyOtpJsonBody = {
    "email": email,
    "otp": otp
  };

  APICalls apiCalls = APICalls(path: APIPath.verifyOTP, body: verifyOtpJsonBody);
  dynamic response = await apiCalls.postData(accessToken: 'accessToken');
  debugPrint('response of verify otp: $response');
  if(response['status'] == 'success') {
    return 'true';
  } else {
    // showSnackbar(context, response['message']);
    return response['message'];
  }
}