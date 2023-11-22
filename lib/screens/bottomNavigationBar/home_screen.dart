import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 206,),
              Center(
                child: RichText(
                  text: TextSpan(
                      text: 'Welcome to\n',
                      style: setTextStyle(25, FontWeight.w400, appColorBlack.withOpacity(0.5)),
                      children:[
                        TextSpan(
                          text: 'Caprics',
                          style: setTextStyle(50, FontWeight.w600, appColorBlack.withOpacity(0.5)),
                        )
                      ]
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
