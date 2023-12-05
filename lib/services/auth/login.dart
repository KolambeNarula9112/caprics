import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:flutter/material.dart';

login(context, email, password) async{
  var loginJsonData = {
    "username": email,
    "password": password,
    "type": "email"
  };
  
  APICalls apiCalls = APICalls(path: APIPath.loginAPI, body: loginJsonData);
  var response = await apiCalls.postData(accessToken: '');
  // debugPrint('response: $response}');
  if(response['status'] == 'success') {
    nextScreenReplacement(context, const LandingScreen());
  }
  else{
    showSnackbar(context, response['message']);
  }
}