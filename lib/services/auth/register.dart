import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:flutter/material.dart';

register(context, email, password, name, phoneNo) async{
  List partName = name.toString().split(" ");
  // debugPrint('name: $partName');
  var registerJsonData = {
    "email": email,
    "fName": partName[0],
    "lName": partName[1],
    "mobileNumber": phoneNo,
    "password": password
  };

  APICalls apiCalls = APICalls(path: APIPath.registerAPI, body: registerJsonData);
  var response = await apiCalls.postData(accessToken: '');
  debugPrint('response: $response}');
  if(response['status'] == 'success') {
    showSnackbar(context, 'Check your mail for email verification and login.');
    nextScreenReplacement(context, const LoginScreen());
  }
  else{
    showSnackbar(context, response['message']);
  }
}