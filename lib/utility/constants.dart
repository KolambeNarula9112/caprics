import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Constants {
  static bool prod = false, downloadingCourse = false;
  static String capricsBaseAPI = prod ? 'https://api.caprics.app/api/' : 'https://apiuat.caprics.app/api/';
  static String capricsUploadsAPI = prod ? 'https://api.caprics.app/' : 'https://apiuat.caprics.app/';
  static double height = 0, width = 0;

  static int totalStorage = 0, previousCoursesStorage = 0;

  static String userLoggedInKey = 'LOGGED_IN_KEY',
      accessToken = 'ACCESS_TOKEN',
      userId = 'USERID',
      userNameKey = 'USERNAME_KEY',
      accessTokenValue = '',
      userIdValue = '',
      userName = '',
      lessonPlanCategoryId = '',
      currentBranchId = '',
      searchHistory = '',
      searchHistoryValue = '',
      domainKey = 'DOMAIN',
      taxanomyKey = 'TAXANOMY',
      downloadedCoursesKey = 'DOWNLOADED_COURSES',
      downloadedDocumentsKey = 'DOWNLOADED_DOCUMENTS',
      downloadedEbooksKey = 'DOWNLOADED_EBOOKS',
      downloadedFlashcardsKey = 'DOWNLOADED_FLASHCARDS',
      skillsKey = 'SKILLS',
      methodologiesKey = 'METHODOLOGIES',
      totalStorageKey = 'TOTAL_STORAGE',
      previousCoursesStorageKey = 'PREVIOUS_COURSES_STORAGE',
      downloadedContentKey = 'DOWNLOADED_CONTENT';

  static bool isCapricsOffered = false;
  static List<Map<String, SectionAccessModel>> sections = [];
  static List<String> downloadedContent = [];
  static Map<String, dynamic> locator = {};

  static signOut(context) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setBool(Constants.userLoggedInKey, false);
    sharedPreferences.setString(Constants.accessToken, '');
    accessTokenValue = '';
    nextScreenPushAndRemoveUntil(context, const LoginScreen());
  }

}

enum PodPlayerVideoSource { youtube, vimeo, network }

enum CompleteStatus { none, skip, complete }