import 'package:caprics/screens/intro_slides.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),

      home: const Caprics(),
    );
  }
}

class Caprics extends StatefulWidget {
  const Caprics({super.key});

  @override
  State<Caprics> createState() => _CapricsState();
}

class _CapricsState extends State<Caprics> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: const IntroSlides(),
    );
  }
}
