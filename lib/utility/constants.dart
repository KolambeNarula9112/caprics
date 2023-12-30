import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Constants {
  static String capricsBaseAPI = 'http://13.54.222.177:5100/api/';
  static String capricsUploadsAPI = 'http://13.54.222.177:5100/';

  static String userLoggedInKey = 'LOGGEDINKEY',
      accessToken = 'ACCESSTOKEN',
      userId = 'USERID',
      accessTokenValue = '',
      userIdValue = '',
      lessonPlanCategoryId = '',
      currentBranchId = '';

  static singOut(context) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setBool(Constants.userLoggedInKey, false);
    sharedPreferences.setString(Constants.accessToken, '');
    accessTokenValue = '';
    nextScreenPushAndRemoveUntil(context, const LoginScreen());
  }
}

enum CompleteStatus { None, Skip, Complete }