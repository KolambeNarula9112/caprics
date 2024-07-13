import 'dart:convert';
import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/firebase_options.dart';
import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/screens/intro_slides.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/utility/providers.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vocsy_epub_viewer/epub_viewer.dart';


class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(const MyApp(),);
}

class MyApp extends StatefulWidget {
  static List<Highlight> highlightList = [];
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}


final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providers,
      child: MaterialApp(
        navigatorKey: navKey,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          // colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
          appBarTheme: const AppBarTheme(
              elevation: 0,
              backgroundColor: Colors.white,
              systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark),
              titleSpacing: 0
          ),
          sliderTheme: SliderThemeData(
              overlayShape: SliderComponentShape.noThumb,
            trackShape: const RoundedRectSliderTrackShape(),
            thumbShape: const RoundSliderThumbShape(
              enabledThumbRadius: 7,
              disabledThumbRadius: 6
            )
          ),
          useMaterial3: true,
        ),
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
      Constants.userName = sharedPreferences.getString(Constants.userNameKey)!;
      Constants.totalStorage = sharedPreferences.getInt(Constants.totalStorageKey) ?? 0;
      Constants.downloadedContent = sharedPreferences.getStringList(Constants.downloadedContentKey) ?? [];
      Constants.previousCoursesStorage = sharedPreferences.getInt(Constants.previousCoursesStorageKey) ?? 0;
    }
    return sharedPreferences.getBool(Constants.userLoggedInKey)?? false;
  }

  @override
  Widget build(BuildContext context) {
    Constants.height = MediaQuery.of(context).size.height;
    Constants.width = MediaQuery.of(context).size.width;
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
                child: CircularProgressIndicator(color: appColorYellow),
              ),
            );
          }
          else if(snapshot.hasData) {
            if(snapshot.data == true) {
              return const LandingScreen(showVideo: true,);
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
