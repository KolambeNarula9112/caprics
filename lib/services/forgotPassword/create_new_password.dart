import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/cupertino.dart';

createNewPassword(context, email, newPassword) async{
  var createNewPasswordJsonBody = {
    "email": email,
    "password": newPassword
  };
  
  APICalls apiCalls = APICalls(path: APIPath.createNewPassword, body: createNewPasswordJsonBody);
  dynamic response = await apiCalls.postData(accessToken: 'accessToken');
  debugPrint('response of create pass: $response');
  showSnackbar(context, response['message']);
  nextScreenPushAndRemoveUntil(context, const LoginScreen());
  // if(response['status'] == 'success'){
  //   showSnackbar(context, response['message']);
  //   nextScreenPushAndRemoveUntil(context, const LoginScreen());
  // } else{
  //   showSnackbar(context, response['message']);
  //   nextScreenPushAndRemoveUntil(context, const LoginScreen());
  // }
}