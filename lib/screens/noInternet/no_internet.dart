import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/download/downloads.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class NoInternet extends StatefulWidget {
  const NoInternet({super.key});

  @override
  State<NoInternet> createState() => _NoInternetState();
}

class _NoInternetState extends State<NoInternet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                      text: 'You do not have internet connection. Please connect to internet.\n',
                      style: setTextStyle(18, FontWeight.w600, Colors.red),
                      children: [
                        TextSpan(
                            text: 'OR\n',
                            style: setTextStyle(18, FontWeight.w600).copyWith(
                                fontStyle: FontStyle.italic)
                        ),
                        TextSpan(
                            text: 'Explore Downloads',
                            style: setTextStyle(18, FontWeight.w600))
                      ]
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
        ElevatedButton(
            onPressed: () {
              nextScreen(context, const Downloads());
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: appColorYellow
            ),
            child: Text('Downloads', style: setTextStyle(15, FontWeight.w500, Colors.white))
        )
      ],
    );
  }
}
