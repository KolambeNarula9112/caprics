import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/assignment/assignment.dart';
import 'package:caprics/screens/download/downloads.dart';
import 'package:caprics/screens/questionManagement/question_management.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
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
      appBar: getMenuAppBar(context),
      drawer: Drawer(
        shape: Border.all(
            color: Colors.white,
            strokeAlign: BorderSide.strokeAlignOutside
        ),
        child: bodyWithReturnArgs(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 206,),
              Center(
                child: InkWell(
                  onTap: (){
                  },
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
              ),
              ElevatedButton(
                  onPressed: () {
                    nextScreen(context, const Downloads());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColorYellow
                  ),
                  child: Text('Downloads', style: setTextStyle(15, FontWeight.w500, Colors.white))
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                  onPressed: () {
                    Constants.singOut(context);
                  },
                  child: const Text('Sign Out')
              ),
              ElevatedButton(
                  onPressed: () {
                    nextScreen(context, const QuestionManagement());
                  },
                  child: const Text('Question Management')
              ),
              ElevatedButton(
                  onPressed: () {
                    nextScreen(context, const Assignment());
                  },
                  child: const Text('Assignment')
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget bodyWithReturnArgs() {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          alignment: Alignment.center,
          child: Text('drawer'),
        ),
      ),
    );
  }
}
