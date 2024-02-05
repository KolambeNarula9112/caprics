import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/profile/certification.dart';
import 'package:caprics/screens/profile/contactDetails/contact_details.dart';
import 'package:caprics/screens/profile/edit_about.dart';
import 'package:caprics/screens/profile/employment_details.dart';
import 'package:caprics/screens/profile/honours_awards.dart';
import 'package:caprics/screens/profile/my_publication.dart';
import 'package:caprics/screens/profile/personalDetails/personal_details.dart';
import 'package:caprics/screens/profile/qualificationExperience/qualification_details.dart';
import 'package:caprics/screens/profile/skills.dart';
import 'package:caprics/screens/profile/volunteer_experience.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  final _aboutFormKey = GlobalKey<FormState>();
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();
    descriptionController = TextEditingController();
  }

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
                    decoration: containerWithYellowBg(),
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
                                  backgroundImage: const AssetImage('assets/images/course.png'),
                                  child:Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration:BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.black.withOpacity(.60)
                                    ),
                                    child:const Image(image: AssetImage('assets/icons/camera.png'),height: 20,) ,
                                  )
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
                                    nextScreen(context, const EditAbout());
                                  },
                                  child: Image.asset('assets/profileIcons/edit.png',height: 15,))
                            ],
                          ),
                          const SizedBox(height: 10,),
                          Text('Lorem ipsum dolor sit amet consectetur. Vel et dui id orci '
                              'vehicula donec vehicula placerat tortor.Lorem ipsum dolor sit amet '
                              'consectetur.',style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50))),
                          InkWell(
                            onTap: (){
                              showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.white,
                                  context: context,
                                  builder: (context) => StatefulBuilder(
                                      builder: (context,setState){
                                        return Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Positioned(
                                              top: -45,
                                              right: 15,
                                              child: InkWell(
                                                  onTap: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: const Icon(Icons.close, size: 35, color: Colors.white,)),
                                            ),
                                            Container(
                                              decoration: const BoxDecoration(
                                                color:Colors.white,
                                                borderRadius: BorderRadius.vertical(
                                                  top: Radius.circular(20),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 18),
                                                child: Form(
                                                  key: _aboutFormKey,
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      const SizedBox(height: 20,),
                                                      Text("About Me", style: setTextStyle(20, FontWeight.w600)),
                                                      Padding(
                                                        padding: const EdgeInsets.only(top:15,bottom: 15),
                                                        child: Stack(
                                                          clipBehavior: Clip.none,
                                                          children: [
                                                            Container(
                                                              height: 130,
                                                              decoration: containerBoader(),
                                                              child: TextFormField(
                                                                controller: descriptionController,
                                                                cursorColor: Colors.black,
                                                                maxLines: 5,
                                                                style: setTextStyle(14, FontWeight.w500),
                                                                decoration: editInputDecoration,
                                                                validator: (value) {
                                                                  if (value!.isEmpty) {
                                                                    return 'Please enter descriptions';
                                                                  }
                                                                  return null;
                                                                },
                                                              ),
                                                            ),
                                                            textFieldTitle(title:'Description')
                                                          ],
                                                        ),
                                                      ),
                                                      Align(alignment: Alignment.center,
                                                        child: Padding(
                                                          padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                                                          child: yellowRoundedButton(saveAbout, 'Save'),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      })
                              );
                            },
                            child: Row(
                              children: [
                                Text('Edit About Me',style: setTextStyle(8, FontWeight.w400),),
                                const Icon(
                                  Icons.arrow_right,
                                  size: 18,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      decoration:containerBoader(),
                      child:  Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                        child: Row(
                          children: [
                            profileCircleItem(image: 'assets/profileIcons/appUpdate.png'),
                            const SizedBox(width: 10,),
                            Text('App Update Available',style: setTextStyle(12, FontWeight.w500),),
                            const Spacer(),
                            Text('v 2.0.290.12',style: setTextStyle(10, FontWeight.w500,appColorDarkRed),),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      decoration:containerBoader(),
                      child:Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            indicatorWithTitle(title: 'Professional Details'),
                            InkWell(
                              onTap: (){
                                nextScreen(context, const EmploymentDetails());
                              },
                              child: detailsItems(
                                  'assets/profileIcons/employeDetails.png',
                                  'Employment Details'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                nextScreen(context, const PersonalDetails());
                              },
                              child: detailsItems(
                                  'assets/profileIcons/personalDetails.png',
                                  'Personal Details'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              nextScreen(context, const ContactDetails());
                              },
                              child: detailsItems(
                                  'assets/profileIcons/contactDetails.png',
                                  'Contact Details'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              nextScreen(context, const QualificationExperience());
                              },
                              child: detailsItems(
                                  'assets/profileIcons/qualifications.png',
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
                      decoration: containerBoader(),
                      child:Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            indicatorWithTitle(title: 'Recognition'),
                            InkWell(
                              onTap: (){
                                nextScreen(context, const Skills());
                              },
                              child: detailsItems(
                                  'assets/profileIcons/skills.png',
                                  'Skills'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                nextScreen(context, const Certification());
                              },
                              child: detailsItems(
                                  'assets/profileIcons/certificate.png',
                                  'Certificate'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                nextScreen(context, const VolunteerExperience());
                              },
                              child: detailsItems(
                                  'assets/profileIcons/volunteer.png',
                                  'Volunteer Experience'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              nextScreen(context, const MyPublication());
                              },
                              child: detailsItems(
                                'assets/profileIcons/publication.png', 'My Publication',),
                            ),
                            InkWell(
                              onTap: (){
                                nextScreen(context, const HonoursAwards());
                              },
                              child: detailsItems(
                                'assets/profileIcons/honour.png',
                                  'Honour & Awards',
                              ),
                            ),
                            InkWell(
                              onTap: (){

                              },
                              child: detailsItems(
                                  'assets/profileIcons/salary.png',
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
                      decoration: containerBoader(),
                      child:Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            indicatorWithTitle(title: 'More'),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  'assets/profileIcons/language.png',
                                  'Languages'
                              ),
                            ),
                            InkWell(
                              onTap: (){

                              },
                              child: detailsItems(
                                  'assets/profileIcons/password.png',
                                  'Update Password'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  'assets/profileIcons/help.png',
                                  'Help & Support'
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                'assets/profileIcons/setting.png',
                                  'Settings',
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                'assets/profileIcons/logout.png',
                                  'Logout',
                              ),
                            ),
                            InkWell(
                              onTap: (){
                              },
                              child: detailsItems(
                                  'assets/profileIcons/delete.png',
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
            child: profileCircleItem(image: itemImage),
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

  saveAbout() {

  }


}
