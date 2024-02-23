import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/screens/intro_slides.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/created_course_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_subtopics_by_topic_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_topics_by_course_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/assignedCourses/recent_courses_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/student_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/temp.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'stateManagementProviders/profile/new_video_playlist_provider.dart';

class MyHttpOverrides extends HttpOverrides{
  // @override
  // HttpClient createHttpClient(SecurityContext? context){
  //   return super.createHttpClient(context)
  //     ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  // }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // HttpOverrides.global = MyHttpOverrides();
  runApp(const MyApp(),);
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => StudentProgressDetailsProvider()),
        ChangeNotifierProvider(create: (context) => CourseProgressDetailsProvider()),
        ChangeNotifierProvider(create: (context) => RecentCoursesProvider()),
        ChangeNotifierProvider(create: (context) => TopicsByCourseProvider()),
        ChangeNotifierProvider(create: (context) => SubtopicsByTopicProvider()),
        ChangeNotifierProvider(create: (context) => CreatedCourseProvider()),
        ChangeNotifierProvider(create: (context) => UpdateProvider()),
        ChangeNotifierProvider(create: (context) => UpdateSaveListProvider()),
        ChangeNotifierProvider(create: (context) => FloatingPlayerWidgetProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          // colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
          useMaterial3: true,
        ),
      //  home: MyHomePage(title: 'sa',),
        home: const Caprics(),
      ),
    );
  }
}

class Caprics extends StatefulWidget {
  const Caprics({super.key});

  @override
  State<Caprics> createState() => _CapricsState();
}

class _CapricsState extends State<Caprics> {

  bool firstTimeLogin = false;

  @override
  void initState() {
    super.initState();
  }

  getSignInStatus() async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.getBool(Constants.userLoggedInKey) == null) {
      firstTimeLogin = true;
    }
    if((sharedPreferences.getString(Constants.accessToken) != null) && (sharedPreferences.getString(Constants.accessToken) != '')){
      Constants.accessTokenValue = sharedPreferences.getString(Constants.accessToken)!;
      Constants.userIdValue = sharedPreferences.getString(Constants.userId)!;
    }
    return sharedPreferences.getBool(Constants.userLoggedInKey)?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: getSignInStatus(),
        builder: (context, snapshot) {
          if(snapshot.hasError) {
            nextScreenPushAndRemoveUntil(context, const LoginScreen());
            showSnackbar(context, snapshot.error.toString());
          }
          else if(!snapshot.hasData) {
            return Scaffold(
              backgroundColor: Colors.white,
              body: Center(
                child: CircularProgressIndicator(color: appColorYellow,),
              ),
            );
          }
          else if(snapshot.hasData) {
            if(snapshot.data == true) {
              return const LandingScreen();
            }
            else {
              if(firstTimeLogin){
                return Scaffold(
                  appBar: appBar,
                  body: const IntroSlides(),
                );
              }
              return const LoginScreen();
            }
          }
          return const SizedBox.shrink();
        }
    );

  }
}
