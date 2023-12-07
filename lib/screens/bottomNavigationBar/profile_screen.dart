import 'package:caprics/colors/colors.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 206,),
                RichText(
                  text: TextSpan(
                      text: 'Welcome to\n',
                      style: setTextStyle(25, FontWeight.w400, appColorBlack.withOpacity(0.5)),
                      children:[
                        TextSpan(
                          text: 'Profile',
                          style: setTextStyle(50, FontWeight.w600, appColorBlack.withOpacity(0.5)),
                        )
                      ]
                  ),
                ),
                ElevatedButton(
                    onPressed: () {
                      Constants.singOut(context);
                    },
                    child: Text('Sign Out')
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
