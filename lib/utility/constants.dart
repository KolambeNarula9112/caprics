import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Constants {
  static bool prod = true;
  static String capricsBaseAPI =
      prod ? 'https://api.caprics.app/api/' : 'https://apiuat.caprics.app/api/';
  static String capricsUploadsAPI =
      prod ? 'https://api.caprics.app/' : 'https://apiuat.caprics.app/';
  static double height = 0, width = 0;

  static int totalStorage = 0,
      previousCoursesStorage =
          0; // , courseStorage = 0, domainStorage = 0, taxanomyStorage = 0, skillsStorage = 0, methodologiesStorage = 0;

  static String userLoggedInKey = 'LOGGEDINKEY',
      accessToken = 'ACCESS_TOKEN',
      userId = 'USERID',
      accessTokenValue = '',
      userIdValue = '',
      lessonPlanCategoryId = '',
      currentBranchId = '',
      searchHistory = '',
      searchHistoryValue = '',
      domainKey = 'DOMAIN',
      taxanomyKey = 'TAXANOMY',
      downloadedCoursesKey = 'DOWNLOADED_COURSES',
      skillsKey = 'SKILLS',
      methodologiesKey = 'METHODOLOGIES',
      totalStorageKey = 'TOTAL_STORAGE',
      previousCoursesStorageKey = 'PREVIOUS_COURSES_STORAGE';
  // courseStorageKey = 'COURSE_STORAGE',
  // domainStorageKey = 'DOMAIN_STORAGE', taxanomyStorageKey = 'TAXANOMY_STORAGE', skillStorageKey = 'SKILL_STORAGE',
  // methodologyStorageKey = 'METHODOLOGY_STORAGE';

  static bool isCapricsOffered = false;
  static List<Map<String, SectionAccessModel>> sections = [];

  static singOut(context) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setBool(Constants.userLoggedInKey, false);
    sharedPreferences.setString(Constants.accessToken, '');
    accessTokenValue = '';
    nextScreenPushAndRemoveUntil(context, const LoginScreen());
  }
}

enum PodPlayerVideoSource { youtube, vimeo, network }

enum CompleteStatus { none, skip, complete }
