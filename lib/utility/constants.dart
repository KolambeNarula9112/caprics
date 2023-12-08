import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Constants {
  static String capricsBaseAPI = 'http://192.168.29.189:5100/api/';

  static String userLoggedInKey = 'LOGGEDINKEY',
      accessToken = 'ACCESSTOKEN', userId = 'USERID',
      accessTokenValue = '', userIdValue = '';


  static singOut(context) async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setBool(Constants.userLoggedInKey, false);
    sharedPreferences.setString(Constants.accessToken, '');
    accessTokenValue = '';
    nextScreenPushAndRemoveUntil(context, const LoginScreen());
  }
}