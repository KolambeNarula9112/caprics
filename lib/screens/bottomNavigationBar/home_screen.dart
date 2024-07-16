import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/assignment/assignment.dart';
import 'package:caprics/screens/download/downloads.dart';
import 'package:caprics/screens/questionManagement/question_management.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/containerStyleBorder/containerDecorations.dart';
import '../monitor_progress/pre_primary_progress.dart';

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
              ElevatedButton(
                  onPressed: () async {
                    await showMonitorProgressDialog().then((k) {
                      // if (k != null){
                      Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (context) => PrePrimaryProgress()
                          )
                      );
                    });
                      //   if (k){
                      //     print('>> TO Pre-Primary-Progress');
                      //     Navigator.of(context).push(
                      //         MaterialPageRoute(builder: (context) => PrePrimaryProgress()
                      //         )
                      //     );
                      //   } else {
                      //     print('>> TO Primary-Progress');
                      //   }
                      // } else {
                      //   print('>> close dialog');
                      // }
                    // }
                    //   );
                  },
                  child: const Text('Monitor Progress')
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                  onPressed: () {
                    Constants.signOut(context);
                    // print(Constants.userIdValue);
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

  Future<bool?> showMonitorProgressDialog()async {
    bool? prePrimaryProgress = await showDialog<bool?>(
      context: context,
      builder: (context){
        return AlertDialog(
          backgroundColor: Colors.white,
          insetPadding: EdgeInsets.all(40),
          contentPadding: EdgeInsets.all(30),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          content: Stack(
            clipBehavior: Clip.none,
            children: [

              Column(
                mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        'assets/images/progress_dialog.svg',
                        semanticsLabel: 'Acme Logo'
                      ),
                      SizedBox(height: 30,),
                      Text(
                        'What progress are you looking for?',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      vGap(30),
                      ElevatedButton(
                        onPressed: (){
                          Navigator.of(context).pop(false);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColorYellow,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          minimumSize: Size(200, 60),
                        ),
                        child: Text('Pre Primary Progress', style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.w600, fontSize: 14
                        ),),
                      ),
                      SizedBox(height: 10,),
                      ElevatedButton(
                        onPressed: (){
                          Navigator.of(context).pop(true);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          minimumSize: Size(200, 60),
                        ),
                        child: Text('Primary Progress', style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14
                        ),
                        ),
                      ),
                    ],
                  ),
              Positioned(
                  top: -50,
                  right: -50,
                  child: IconButton(
                    icon: Icon(Icons.close, color: Colors.white, size: 20,),
                    style: IconButton.styleFrom(
                      shape: CircleBorder(side: BorderSide(color: Colors.white, width: 2)),
                      backgroundColor: appColorRed
                    ),
                    onPressed: (){
                      Navigator.pop(context);
                    },
                  )
              ),
            ],
          ),
        );
      }
    );
    return prePrimaryProgress;
  }

}
