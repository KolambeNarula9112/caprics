import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/profile/qualificationExperience/add_qualifications.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

import 'add_experience.dart';

class EditQualification extends StatefulWidget {
  const EditQualification({super.key});

  @override
  State<EditQualification> createState() => _EditQualificationState();
}

class _EditQualificationState extends State<EditQualification> {

  List qualificationList = [
    {
      'universityName': 'National Institute of Technology',
      'courseName': 'B.S.C, Computer Science ',
      'year': '2016-2019',
      'grade': '8',
    },
  ];
  List experienceList = [
    {
      'name': 'Lorem Ipsum',
      'employmentName': 'Deep',
      'experience': '20-6-20 - Present, 1 year',
      'city': 'Noida',
    },
    {
      'name': 'Lorem Ipsum',
      'employmentName': 'Deep',
      'experience': '20-6-20 - Present, 1 year',
      'city': 'Noida',
    },
  ];
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController expController;


  editQualificationDetailEdit(){
    //nextScreen(context, const EditQualification());
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    expController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Qualification & Experience', edit: true, editFunction:editQualificationDetailEdit ),
      body:  SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 25),
                    child: Form(
                      key: _editFormKey,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            decoration: containerBoader(),
                            child: TextFormField(
                              controller: expController,
                              cursorColor: Colors.black,
                              keyboardType: TextInputType.number,
                              style: setTextStyle(14, FontWeight.w500),
                              decoration: editInputDecoration,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter Total Years of Experience';
                                }
                                return null;
                              },
                            ),
                          ),
                          textFieldTitle(title:'Total Years of Experience')
                        ],
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Qualification',style: setTextStyle(17, FontWeight.w600),),
                      InkWell(
                        onTap: (){
                          nextScreen(context, const AddQualifications());
                        },
                        child: Container(
                          padding: const EdgeInsets.only(left: 5,right: 5),
                          width: MediaQuery.of(context).size.width*.20,
                          decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text('+',style: setTextStyle(20, FontWeight.w500),),
                              Text('Add',style: setTextStyle(15, FontWeight.w500),)
                            ],
                          ),

                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount:qualificationList.length ,
                      itemBuilder: (context, index){
                        final identificationsItem = qualificationList[index];
                        return  Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child:  Container(
                            padding: const EdgeInsets.all(12),
                            // width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                color:appColorYellow.withOpacity(.30)
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(identificationsItem['universityName'],style: setTextStyle(12, FontWeight.w600),),
                                    const Spacer(),
                                    Image.asset('assets/profileIcons/edit.png'),
                                    const SizedBox(width: 15,),
                                    Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,),
                                  ],
                                ),
                                Text(identificationsItem['courseName'],style: setTextStyle(12, FontWeight.w400),),
                                Text(identificationsItem['year'],style: setTextStyle(12, FontWeight.w400),),
                                Text(identificationsItem['grade'],style: setTextStyle(12, FontWeight.w400),),
                              ],
                            ),
                          ),
                        );
                      },

                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Experience',style: setTextStyle(17, FontWeight.w600),),
                      InkWell(
                        onTap: (){
                          nextScreen(context, const AddExperience());
                        },
                        child: Container(
                          padding: const EdgeInsets.only(left: 5,right: 5),
                          width: MediaQuery.of(context).size.width*.20,
                          decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text('+',style: setTextStyle(20, FontWeight.w500),),
                              Text('Add',style: setTextStyle(15, FontWeight.w500),)
                            ],
                          ),

                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount:experienceList.length ,
                      itemBuilder: (context, index){
                        final experienceListItem = experienceList[index];
                        return  Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child:  Container(
                            padding: const EdgeInsets.all(12),
                            // width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                color:appColorYellow.withOpacity(.30)
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(experienceListItem['name'],style: setTextStyle(12, FontWeight.w600),),
                                    const Spacer(),
                                    Image.asset('assets/profileIcons/edit.png'),
                                    const SizedBox(width: 15,),
                                    Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text('Employment Name-',style: setTextStyle(12, FontWeight.w500),),
                                    Text(experienceListItem['employmentName'],style: setTextStyle(12, FontWeight.w400),),
                                  ],
                                ),
                                Text(experienceListItem['experience'],style: setTextStyle(12, FontWeight.w400),),
                                Text(experienceListItem['city'],style: setTextStyle(12, FontWeight.w400),),
                              ],
                            ),
                          ),
                        );
                      },

                    ),
                  ),
                ],
              ),
            ),
          )
      ),
    );
  }
}
