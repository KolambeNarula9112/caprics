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
    "type": "Staff"
  };
  
  APICalls apiCalls = APICalls(path: APIPath.loginAPI, body: loginJsonData);
  var response = await apiCalls.postData();
  // debugPrint('response: $response');
  if(response['status'] == 'success') {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setBool(Constants.userLoggedInKey, true);
    sharedPreferences.setString(Constants.accessToken, response['accessToken']);
    sharedPreferences.setString(Constants.userId, response['user']['_id']);
    sharedPreferences.setString(Constants.userNameKey, response['user']['fName']);
    Constants.accessTokenValue = response['accessToken'];
    Constants.userIdValue = response['user']['_id'];
    Constants.userName = response['user']['fName'];
    if(response['user']['usertype'] == 'Staff') {
      nextScreenReplacement(context, const LandingScreen(showVideo: false));
    } else {
      showSnackbar(context, 'Only staff can login to the app!');
    }
    // debugPrint('user id: ${Constants.userIdValue}');

  }
  else{
    showSnackbar(context, response['message']);
  }
}