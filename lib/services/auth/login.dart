import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setBool(Constants.userLoggedInKey, true);
    sharedPreferences.setString(Constants.accessToken, response['accessToken']);
    Constants.accessTokenValue = response['accessToken'];
    nextScreenReplacement(context, const LandingScreen());
  }
  else{
    showSnackbar(context, response['message']);
  }
}