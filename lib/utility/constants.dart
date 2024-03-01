import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Constants {
  static String capricsBaseAPI = 'https://apiuat.caprics.app/api/';
  static String capricsUploadsAPI = 'https://apiuat.caprics.app/';

  static String userLoggedInKey = 'LOGGEDINKEY',
      accessToken = 'ACCESSTOKEN',
      userId = 'USERID',
      accessTokenValue = '',
      userIdValue = '',
      lessonPlanCategoryId = '',
      currentBranchId = '';

  static bool isCapricsOffered = false;
  // static List<Map<String, bool>> assignCourseAccess = [];
  // static List<Map<String, bool>> viewCourseAccess = [];
  // static List<Map<String, bool>> updateProgressAccess = [];
  static List<Map<String, SectionAccessModel>> sections = [];

  static singOut(context) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setBool(Constants.userLoggedInKey, false);
    sharedPreferences.setString(Constants.accessToken, '');
    accessTokenValue = '';
    nextScreenPushAndRemoveUntil(context, const LoginScreen());
  }
}

enum PodPlayerVideoSource {youtube, vimeo, network}

enum CompleteStatus {None, Skip, Complete}