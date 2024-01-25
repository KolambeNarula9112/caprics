import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EditAbout extends StatefulWidget {
  const EditAbout({super.key});

  @override
  State<EditAbout> createState() => _EditAboutState();
}

class _EditAboutState extends State<EditAbout> {
  final _editFormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, ''),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: appColorYellow,
                    child: CircleAvatar(
                        radius: 57,
                        backgroundColor: Colors.white,
                        //backgroundImage: AssetImage('assets/images/course.png'),
                        child:Container(
                          padding: EdgeInsets.all(2),
                          decoration:BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey
                          ),
                          child:Image(image: AssetImage('assets/profileIcons/upload.png'),height: 30,) ,
                        )
                      // Icon(
                      //   Icons.verified,
                      //   color: Colors.blue,
                      //   size: 5,
                      // ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text('Upload File',style: setTextStyle(16, FontWeight.w500,appColorBlack.withOpacity(.50)),),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                    child: Form(
                        key: _editFormKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                TextFormField(
                                  style: TextStyle(color:Colors.grey),
                                  decoration:
                                  const InputDecoration(
                                    contentPadding: EdgeInsets.all(10),
                                    errorStyle: TextStyle(
                                        fontSize: 12,
                                        color: Color.fromRGBO(240, 41, 41, 1)
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                                    ),
                                    disabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                                    ),
                                  ),
                                  // const InputDecoration(
                                  //   fillColor: Colors.grey,
                                  //   contentPadding: EdgeInsets.all(0),
                                  //   isDense: true,
                                  //   hintText: 'First Name',
                                  //   label: Text('deep'),
                                  //   enabledBorder: OutlineInputBorder(),
                                  //   focusedBorder: OutlineInputBorder(),
                                  //   errorBorder:OutlineInputBorder(),
                                  //   // UnderlineInputBorder(
                                  //   //     borderSide: BorderSide(color: Colors.red)),
                                  //   hintStyle: TextStyle(color: Colors.grey),
                                  // ),
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Name';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            )

                          ],
                        )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}
