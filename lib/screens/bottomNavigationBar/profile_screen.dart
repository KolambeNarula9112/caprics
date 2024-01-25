import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/profile/edit_about.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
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
      appBar: getBackButtonAppBar(context, ''),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color:appColorYellow.withOpacity(.30)
                    ),
                    child:  Padding(
                      padding: const EdgeInsets.only(left: 15,right: 15,top: 20,bottom: 10),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 35,
                                backgroundColor: appColorYellow,
                                child: CircleAvatar(
                                  radius: 33,
                                  backgroundImage: AssetImage('assets/images/course.png'),
                                  child:Container(
                                    padding: EdgeInsets.all(2),
                                    decoration:BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.black.withOpacity(.60)
                                    ),
                                    child:Image(image: AssetImage('assets/icons/camera.png'),height: 20,) ,
                                  )
                                  // Icon(
                                  //   Icons.verified,
                                  //   color: Colors.blue,
                                  //   size: 5,
                                  // ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Alex Marshall',style: setTextStyle(16, FontWeight.w600),),
                                    Text('alexmarshall@gmail.com',style: setTextStyle(12, FontWeight.w400),),
                                    Text('+919632587412',style: setTextStyle(10, FontWeight.w400,)),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              InkWell(
                                  onTap: (){
                                    nextScreen(context, EditAbout());
                                  },
                                  child: Image.asset('assets/profileIcons/edit.png',height: 15,))
                            ],
                          ),
                          const SizedBox(height: 10,),
                          Text('Lorem ipsum dolor sit amet consectetur. Vel et dui id orci '
                              'vehicula donec vehicula placerat tortor.Lorem ipsum dolor sit amet '
                              'consectetur.',style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50))),
                          Row(
                            children: [
                              Text('Edit About Me',style: setTextStyle(8, FontWeight.w400),),
                              Icon(
                                Icons.arrow_right,
                                size: 18,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: Colors.grey),
                      ),
                      child:  Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration:BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: appColorYellow.withOpacity(.30)
                              ),
                              child:Image.asset('assets/profileIcons/appUpdate.png',height: 20)
                            ),
                            SizedBox(width: 10,),
                            Text('App Update Avaliable',style: setTextStyle(12, FontWeight.w500),),
                            Spacer(),
                            Text('v 2.0.290.12',style: setTextStyle(10, FontWeight.w500,appColorDarkRed),),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: Colors.grey),
                      ),
                      child:Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 3,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(14),
                                        bottomRight: Radius.circular(14)
                                    ),
                                    color: appColorYellow,
                                  ),
                                ),
                                const SizedBox(width: 10,),
                                Text('Professional Details',style: setTextStyle(10, FontWeight.w600),),
                              ],
                            ),
                            InkWell(
                              onTap: (){

                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/employeDetails.png',height: 20),
                                  'Employment Details'
                              ),
                            ),
                            InkWell(
                              onTap: (){

                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/personalDetails.png',height: 20),
                                  'Personal Details'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/contactDetails.png',height: 20),
                                  'Contact Details'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/qualifications.png',height: 20),
                                  'Qualification & Experience',
                                visibilty: false
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: Colors.grey),
                      ),
                      child:Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 3,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.only(
                                        topRight: Radius.circular(14),
                                        bottomRight: Radius.circular(14)
                                    ),
                                    color: appColorYellow,
                                  ),
                                ),
                                const SizedBox(width: 10,),
                                Text('Recognition',style: setTextStyle(10, FontWeight.w600),),
                              ],
                            ),
                            InkWell(
                              onTap: (){

                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/skills.png',height: 20),
                                  'Skills'
                              ),
                            ),
                            InkWell(
                              onTap: (){

                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/certificate.png',height: 20),
                                  'Certificate'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/volunteer.png',height: 20),
                                  'Volunteer Experience'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/publication.png',height: 20),
                                  'My Publication',
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/honour.png',height: 20),
                                  'Honour & Awards',
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/salary.png',height: 20),
                                  'Salary Details',
                                visibilty: false
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: Colors.grey),
                      ),
                      child:Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 3,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.only(
                                        topRight: Radius.circular(14),
                                        bottomRight: Radius.circular(14)
                                    ),
                                    color: appColorYellow,
                                  ),
                                ),
                                const SizedBox(width: 10,),
                                Text('More',style: setTextStyle(10, FontWeight.w600),),
                              ],
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/language.png',height: 20),
                                  'Languages'
                              ),
                            ),
                            InkWell(
                              onTap: (){

                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/password.png',height: 20),
                                  'Update Password'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/help.png',height: 20),
                                  'Help & Support'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/setting.png',height: 20),
                                  'Settings',
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/logout.png',height: 20),
                                  'Logout',
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  Image.asset('assets/profileIcons/delete.png',height: 20),
                                  'Delete My Account',
                                visibilty: false
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  detailsItems(itemImage,title,{visibilty = true})
  {
    return Padding(
      padding: const EdgeInsets.only(left: 10,top: 10,bottom: 0),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
                padding: EdgeInsets.all(5),
                decoration:BoxDecoration(
                    shape: BoxShape.circle,
                    color: appColorYellow.withOpacity(.30)
                ),
                child: itemImage
              //  Image.asset('assets/profileIcons/employeDetails.png',height: 20)
            ),
          ),
          const SizedBox(width: 10,),
          Expanded(
            flex: 9,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(title,style: setTextStyle(12, FontWeight.w500),),
                      Image.asset('assets/profileIcons/arrow.png',height: 20,),
                    ],
                  ),
                ),
                const SizedBox(height: 8,),
                Visibility(
                    visible: visibilty,
                    child: const Divider(color: Colors.grey, thickness: 1, height: 2,)),
              ],
            ),
          )
        ],
      ),
    );
  }


}
