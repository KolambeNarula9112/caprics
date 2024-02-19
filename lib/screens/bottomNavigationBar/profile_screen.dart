import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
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
import 'package:caprics/services/profileManagement/get_employee_details_service.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _aboutFormKey = GlobalKey<FormState>();
  late TextEditingController descriptionController;
  late ExpandableController expandableControllerList;
  bool loading = false;
  late final EmployeeDetailsModels employeeDetails;

  @override
  void initState() {
    super.initState();
    descriptionController = TextEditingController();
    expandableControllerList = ExpandableController();
    getEmployeeDetails(Constants.userIdValue).then((value) {
      employeeDetails = value;
      Provider.of<UpdateProvider>(context, listen: false)
          .updateAbout(context); //'${employeeDetails.staff?.aboutMe}'
      if (mounted) {
        setState(() {
          loading = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UpdateProvider>(builder: (context, value, child) {
      return loading
          ? Scaffold(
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
                          // Padding(
                          //   padding: const EdgeInsets.only(top: 35,bottom: 20),
                          //   child: Stack(
                          //     clipBehavior: Clip.none,
                          //     children: [
                          //       Padding(
                          //         padding: const EdgeInsets.only(top: 10, bottom: 10),
                          //         child: Container(
                          //           decoration: BoxDecoration(
                          //               borderRadius: BorderRadius.circular(10),
                          //               color: appColorYellow,
                          //               image: const DecorationImage(image: AssetImage('assets/profileIcons/box_base.png',),fit: BoxFit.cover),
                          //               boxShadow: [
                          //                 BoxShadow(
                          //                     color:
                          //                     Colors.grey.withOpacity(0.5),
                          //                     offset: const Offset(0, 1),
                          //                     blurRadius: 4,
                          //                     spreadRadius: 0.5)
                          //               ]),
                          //           child: ExpandablePanel(
                          //               controller: expandableControllerList..addListener(() {
                          //                   setState(() {});
                          //                 }),
                          //               theme: const ExpandableThemeData(
                          //                   hasIcon: false,
                          //                   useInkWell: false,
                          //                   animationDuration:
                          //                   Duration(milliseconds: 200)),
                          //               header: Container(
                          //                 decoration: BoxDecoration(
                          //                   borderRadius: expandableControllerList.expanded
                          //                       ? const BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10))
                          //                       : BorderRadius.circular(10),
                          //                   color: appColorYellow,
                          //                   image: const DecorationImage(image: AssetImage('assets/profileIcons/box_base.png',),fit: BoxFit.cover),
                          //                 ),
                          //                 child: Padding(
                          //                   padding: const EdgeInsets.only(left: 20,right: 20, top: 35,bottom: 10),
                          //                   child: Column(
                          //                     crossAxisAlignment: CrossAxisAlignment.start,
                          //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                     children: [
                          //                       Text(
                          //                        'Alex Marshall',
                          //                         style: setTextStyle(16, FontWeight.w600),
                          //                       ),
                          //                       Row(
                          //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                         children: [
                          //                           Text(
                          //                             'Caprices Education Pvt Ltd | OrgID:1234',
                          //                             style: setTextStyle(12, FontWeight.w400),
                          //                           ),
                          //                           expandableControllerList.expanded
                          //                               ? const Icon(Icons.keyboard_arrow_up_rounded,)
                          //                               : const Icon(Icons.keyboard_arrow_down_rounded,),
                          //                         ],
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ),
                          //               collapsed: Container(),
                          //               expanded: Padding(
                          //                 padding: const EdgeInsets.only(left: 20,right: 20,bottom: 10),
                          //                 child: Column(
                          //                   children: [
                          //                     const Divider(color: Colors.black, thickness: .50, height: 1,),
                          //                     const SizedBox(height: 10,),
                          //                     Row(
                          //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                       children: [
                          //                         Text('Email',style: setTextStyle(12, FontWeight.w500),),
                          //                         Text('abc@gmail.com',style: setTextStyle(10, FontWeight.w400),),
                          //                       ],
                          //                     ),
                          //                     Padding(
                          //                       padding: const EdgeInsets.symmetric(vertical: 10),
                          //                       child: Row(
                          //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                         children: [
                          //                           Text('Phone',style: setTextStyle(12, FontWeight.w500),),
                          //                           Text('+91-8965326589',style: setTextStyle(10, FontWeight.w400),),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                     Row(
                          //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                       children: [
                          //                         Text('Team',style: setTextStyle(12, FontWeight.w500),),
                          //                         Text('Caprices Education Pvt Ltd',style: setTextStyle(10, FontWeight.w400),),
                          //                       ],
                          //                     ),
                          //                   ],
                          //                 ),
                          //               )),
                          //         ),
                          //       ),
                          //        Positioned(
                          //         top: -30,
                          //           left: 10,
                          //           child:  InkWell(
                          //             onTap: (){
                          //               nextScreen(context, const EditAbout());
                          //             },
                          //             child: const CircleAvatar(
                          //               radius: 35,
                          //               backgroundImage: AssetImage('assets/images/stMarySchool.png'),
                          //             ),
                          //           ),
                          //       )
                          //     ],
                          //   ),
                          // ),
                          // Row(
                          //   children: [
                          //     Expanded(
                          //       flex: 1,
                          //       child: Container(
                          //         height: 88,
                          //         decoration:containerBoader(),
                          //         child: Padding(
                          //           padding: const EdgeInsets.only(left: 12,right: 12,top: 10,bottom: 10),
                          //           child: Column(
                          //             crossAxisAlignment: CrossAxisAlignment.start,
                          //             children: [
                          //               Align(
                          //                 alignment: Alignment.centerRight,
                          //                 child: Container(
                          //                     padding: const EdgeInsets.all(5),
                          //                     decoration:BoxDecoration(
                          //                         shape: BoxShape.circle,
                          //                         color: appColorYellow
                          //                     ),
                          //                     child:Image.asset('assets/profileIcons/appUpdate.png',color: Colors.white,height: 20)
                          //                 ),
                          //
                          //               ),
                          //               Text('Sync',style: setTextStyle(14, FontWeight.w500),),
                          //               Text('Last Sync: Today 11:06 AM',style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                          //             ],
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //     const SizedBox(width: 12,),
                          //     Expanded(
                          //       flex: 1,
                          //       child: Container(
                          //         height: 88,
                          //         decoration:containerBoader(),
                          //         child: Padding(
                          //           padding: const EdgeInsets.only(left: 12,right: 12,top: 10,bottom: 10),
                          //           child: Column(
                          //             crossAxisAlignment: CrossAxisAlignment.start,
                          //             children: [
                          //               Align(
                          //                 alignment: Alignment.centerRight,
                          //                 child: Container(
                          //                     padding: const EdgeInsets.all(5),
                          //                     child:Image.asset('assets/profileIcons/home_screen.png',height: 20)
                          //                 ),
                          //               ),
                          //               const SizedBox(height: 15,),
                          //               Text('Set Home Screen',style: setTextStyle(14, FontWeight.w500),),
                          //             ],
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //   ],
                          // ),

                          Container(
                            decoration: containerWithYellowBg(),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 15, right: 15, top: 20, bottom: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CircleAvatar(
                                        radius: 35,
                                        backgroundColor: appColorYellow,
                                        child: CircleAvatar(
                                          radius: 33,
                                          backgroundColor: Colors.grey,
                                          backgroundImage: NetworkImage(
                                              Constants.capricsUploadsAPI +
                                                  (employeeDetails
                                                          .staff
                                                          ?.userId!
                                                          .profilePic ??
                                                      '')),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${value.employeeDetails?.staff?.userId?.fName ?? 'FName'} ${value.employeeDetails?.staff?.userId?.lName ?? 'LName'}',
                                              style: setTextStyle(
                                                  16, FontWeight.w600),
                                            ),
                                            Text(
                                              value.employeeDetails?.staff
                                                      ?.userId?.email ??
                                                  'email',
                                              style: setTextStyle(
                                                  12, FontWeight.w400),
                                            ),
                                            Text(
                                                '${value.employeeDetails?.staff?.userId?.mobileNumber ?? 'mobileNumber'}',
                                                style: setTextStyle(
                                                  10,
                                                  FontWeight.w400,
                                                )),
                                          ],
                                        ),
                                      ),
                                      const Spacer(),
                                      InkWell(
                                          onTap: () {
                                            nextScreen(
                                                context,
                                                EditAbout(
                                                  employeeDetailsDetails:
                                                      value.employeeDetails,
                                                ));
                                          },
                                          child: Image.asset(
                                            'assets/profileIcons/edit.png',
                                            height: 15,
                                          ))
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                      (value.employeeDetails?.staff?.aboutMe ??
                                          'About me'),
                                      style: setTextStyle(10, FontWeight.w400,
                                          appColorBlack.withOpacity(.50))),
                                  InkWell(
                                    onTap: () {
                                      showModalBottomSheet(
                                          isScrollControlled: true,
                                          backgroundColor: Colors.white,
                                          context: context,
                                          builder: (context) => StatefulBuilder(
                                                  builder: (context, setState) {
                                                return Stack(
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Positioned(
                                                      top: -45,
                                                      right: 15,
                                                      child: InkWell(
                                                          onTap: () {
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          child: const Icon(
                                                            Icons.close,
                                                            size: 35,
                                                            color: Colors.white,
                                                          )),
                                                    ),
                                                    Container(
                                                      decoration:
                                                          const BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .vertical(
                                                          top: Radius.circular(
                                                              20),
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 18),
                                                        child: Form(
                                                          key: _aboutFormKey,
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              const SizedBox(
                                                                height: 20,
                                                              ),
                                                              Text("About Me",
                                                                  style: setTextStyle(
                                                                      20,
                                                                      FontWeight
                                                                          .w600)),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        top: 15,
                                                                        bottom:
                                                                            15),
                                                                child: Stack(
                                                                  clipBehavior:
                                                                      Clip.none,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          130,
                                                                      decoration:
                                                                          containerBoader(),
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            descriptionController,
                                                                        cursorColor:
                                                                            Colors.black,
                                                                        maxLines:
                                                                            5,
                                                                        style: setTextStyle(
                                                                            14,
                                                                            FontWeight.w500),
                                                                        decoration:
                                                                            editInputDecoration,
                                                                        validator:
                                                                            (value) {
                                                                          if (value!
                                                                              .isEmpty) {
                                                                            return 'Please enter descriptions';
                                                                          }
                                                                          return null;
                                                                        },
                                                                      ),
                                                                    ),
                                                                    textFieldTitle(
                                                                        title:
                                                                            'Description')
                                                                  ],
                                                                ),
                                                              ),
                                                              Align(
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: Padding(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          30,
                                                                      vertical:
                                                                          20),
                                                                  child: yellowRoundedButton(
                                                                      saveAbout,
                                                                      'Save'),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              }));
                                    },
                                    child: Row(
                                      children: [
                                        Text(
                                          'Edit About Me',
                                          style:
                                              setTextStyle(8, FontWeight.w400),
                                        ),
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
                              decoration: containerBoader(),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                child: Row(
                                  children: [
                                    profileCircleItem(
                                        image:
                                            'assets/profileIcons/appUpdate.png'),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      'App Update Available',
                                      style: setTextStyle(12, FontWeight.w500),
                                    ),
                                    const Spacer(),
                                    Text(
                                      'v 2.0.290.12',
                                      style: setTextStyle(
                                          10, FontWeight.w500, appColorDarkRed),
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
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Column(
                                  children: [
                                    indicatorWithTitle(
                                        title: 'Professional Details'),
                                    InkWell(
                                      onTap: () {
                                        nextScreen(
                                            context,
                                            EmploymentDetails(
                                              employeeDetailsModels:
                                                  value.employeeDetails,
                                            ));
                                      },
                                      child: detailsItems(
                                          'assets/profileIcons/employeDetails.png',
                                          'Employment Details'),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        nextScreen(
                                            context,
                                            PersonalDetails(
                                              employeeDetailsModels:
                                                  value.employeeDetails,
                                            ));
                                      },
                                      child: detailsItems(
                                          'assets/profileIcons/personalDetails.png',
                                          'Personal Details'),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        nextScreen(
                                            context,
                                            ContactDetails(
                                              employeeDetailsModels:
                                                  value.employeeDetails,
                                            ));
                                      },
                                      child: detailsItems(
                                          'assets/profileIcons/contactDetails.png',
                                          'Contact Details'),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        nextScreen(
                                            context,
                                            QualificationExperience(
                                              employeeDetailsModels:
                                                  value.employeeDetails,
                                            ));
                                      },
                                      child: detailsItems(
                                          'assets/profileIcons/qualifications.png',
                                          'Qualification & Experience',
                                          visibilty: false),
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
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Column(
                                  children: [
                                    indicatorWithTitle(title: 'Recognition'),
                                    InkWell(
                                      onTap: () {
                                        nextScreen(
                                            context,
                                            SkillsProfile(
                                              employeeDetailsModels:
                                                  value.employeeDetails,
                                            ));
                                      },
                                      child: detailsItems(
                                          'assets/profileIcons/skills.png',
                                          'Skills'),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        nextScreen(
                                            context,
                                            Certification(
                                              employeeDetailsModels:
                                                  value.employeeDetails,
                                            ));
                                      },
                                      child: detailsItems(
                                          'assets/profileIcons/certificate.png',
                                          'Certificate'),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        nextScreen(
                                            context,
                                            VolunteerPage(
                                              employeeDetailsModels:
                                                  value.employeeDetails,
                                            ));
                                      },
                                      child: detailsItems(
                                          'assets/profileIcons/volunteer.png',
                                          'Volunteer Experience'),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        nextScreen(
                                            context,
                                            MyPublication(
                                              employeeDetailsModels:
                                                  value.employeeDetails,
                                            ));
                                      },
                                      child: detailsItems(
                                        'assets/profileIcons/publication.png',
                                        'My Publication',
                                      ),
                                    ),
                                    InkWell(
                                      onTap: (){
                                        nextScreen(context,  MyPublication(employeeDetailsModels: value.employeeDetails,));
                                      },
                                      child: detailsItems(
                                        'assets/profileIcons/publication.png', 'My Publication',),
                                    ),
                                    InkWell(
                                      onTap: (){
                                        nextScreen(context, HonoursAwards(employeeDetailsModels: value.employeeDetails,));
                                      },
                                      child: detailsItems(
                                        'assets/profileIcons/honour.png',
                                        'Honour & Awards',
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {},
                                      child: detailsItems(
                                          'assets/profileIcons/salary.png',
                                          'Salary Details',
                                          visibilty: false),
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
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Column(
                                  children: [
                                    indicatorWithTitle(title: 'More'),
                                    InkWell(
                                      onTap: () {},
                                      child: detailsItems(
                                          'assets/profileIcons/language.png',
                                          'Languages'),
                                    ),
                                    InkWell(
                                      onTap: () {},
                                      child: detailsItems(
                                          'assets/profileIcons/password.png',
                                          'Update Password'),
                                    ),
                                    InkWell(
                                      onTap: () {},
                                      child: detailsItems(
                                          'assets/profileIcons/help.png',
                                          'Help & Support'),
                                    ),
                                    InkWell(
                                      onTap: () {},
                                      child: detailsItems(
                                        'assets/profileIcons/setting.png',
                                        'Settings',
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {},
                                      child: detailsItems(
                                        'assets/profileIcons/logout.png',
                                        'Logout',
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {},
                                      child: detailsItems(
                                          'assets/profileIcons/delete.png',
                                          'Delete My Account',
                                          visibilty: false),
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
            )
          : Center(
              child: CircularProgressIndicator(
                color: appColorYellow,
              ),
            );
    });

    //   Scaffold(
    //   backgroundColor: Colors.white,
    //   appBar: getBackButtonAppBar(context, ''),
    //   body: SafeArea(
    //     child: SingleChildScrollView(
    //       child: Align(
    //         alignment: Alignment.center,
    //         child: Padding(
    //           padding: const EdgeInsets.symmetric(horizontal: 20),
    //           child: Column(
    //             children: [
    //               Container(
    //                 decoration: containerWithYellowBg(),
    //                 child:  Padding(
    //                   padding: const EdgeInsets.only(left: 15,right: 15,top: 20,bottom: 10),
    //                   child: Column(
    //                     children: [
    //                       Row(
    //                         crossAxisAlignment: CrossAxisAlignment.start,
    //                         children: [
    //                           CircleAvatar(
    //                             radius: 35,
    //                             backgroundColor: appColorYellow,
    //                             child: CircleAvatar(
    //                               radius: 33,
    //                               backgroundImage: const AssetImage('assets/images/course.png'),
    //                               child:Container(
    //                                 padding: const EdgeInsets.all(2),
    //                                 decoration:BoxDecoration(
    //                                   shape: BoxShape.circle,
    //                                   color: Colors.black.withOpacity(.60)
    //                                 ),
    //                                 child:const Image(image: AssetImage('assets/icons/camera.png'),height: 20,) ,
    //                               )
    //                             ),
    //                           ),
    //                           Padding(
    //                             padding: const EdgeInsets.symmetric(horizontal: 10),
    //                             child: Column(
    //                               crossAxisAlignment: CrossAxisAlignment.start,
    //                               children: [
    //                                 Text('Alex Marshall',style: setTextStyle(16, FontWeight.w600),),
    //                                 Text('alexmarshall@gmail.com',style: setTextStyle(12, FontWeight.w400),),
    //                                 Text('+919632587412',style: setTextStyle(10, FontWeight.w400,)),
    //                               ],
    //                             ),
    //                           ),
    //                           const Spacer(),
    //                           InkWell(
    //                               onTap: (){
    //                                 nextScreen(context, const EditAbout());
    //                               },
    //                               child: Image.asset('assets/profileIcons/edit.png',height: 15,))
    //                         ],
    //                       ),
    //                       const SizedBox(height: 10,),
    //                       Text('Lorem ipsum dolor sit amet consectetur. Vel et dui id orci '
    //                           'vehicula donec vehicula placerat tortor.Lorem ipsum dolor sit amet '
    //                           'consectetur.',style: setTextStyle(10, FontWeight.w400,appColorBlack.withOpacity(.50))),
    //                       InkWell(
    //                         onTap: (){
    //                           showModalBottomSheet(
    //                               isScrollControlled: true,
    //                               backgroundColor: Colors.white,
    //                               context: context,
    //                               builder: (context) => StatefulBuilder(
    //                                   builder: (context,setState){
    //                                     return Stack(
    //                                       clipBehavior: Clip.none,
    //                                       children: [
    //                                         Positioned(
    //                                           top: -45,
    //                                           right: 15,
    //                                           child: InkWell(
    //                                               onTap: () {
    //                                                 Navigator.pop(context);
    //                                               },
    //                                               child: const Icon(Icons.close, size: 35, color: Colors.white,)),
    //                                         ),
    //                                         Container(
    //                                           decoration: const BoxDecoration(
    //                                             color:Colors.white,
    //                                             borderRadius: BorderRadius.vertical(
    //                                               top: Radius.circular(20),
    //                                             ),
    //                                           ),
    //                                           child: Padding(
    //                                             padding: const EdgeInsets.symmetric(horizontal: 18),
    //                                             child: Form(
    //                                               key: _aboutFormKey,
    //                                               child: Column(
    //                                                 crossAxisAlignment: CrossAxisAlignment.start,
    //                                                 mainAxisSize: MainAxisSize.min,
    //                                                 children: [
    //                                                   const SizedBox(height: 20,),
    //                                                   Text("About Me", style: setTextStyle(20, FontWeight.w600)),
    //                                                   Padding(
    //                                                     padding: const EdgeInsets.only(top:15,bottom: 15),
    //                                                     child: Stack(
    //                                                       clipBehavior: Clip.none,
    //                                                       children: [
    //                                                         Container(
    //                                                           height: 130,
    //                                                           decoration: containerBoader(),
    //                                                           child: TextFormField(
    //                                                             controller: descriptionController,
    //                                                             cursorColor: Colors.black,
    //                                                             maxLines: 5,
    //                                                             style: setTextStyle(14, FontWeight.w500),
    //                                                             decoration: editInputDecoration,
    //                                                             validator: (value) {
    //                                                               if (value!.isEmpty) {
    //                                                                 return 'Please enter descriptions';
    //                                                               }
    //                                                               return null;
    //                                                             },
    //                                                           ),
    //                                                         ),
    //                                                         textFieldTitle(title:'Description')
    //                                                       ],
    //                                                     ),
    //                                                   ),
    //                                                   Align(alignment: Alignment.center,
    //                                                     child: Padding(
    //                                                       padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
    //                                                       child: yellowRoundedButton(saveAbout, 'Save'),
    //                                                     ),
    //                                                   ),
    //                                                 ],
    //                                               ),
    //                                             ),
    //                                           ),
    //                                         ),
    //                                       ],
    //                                     );
    //                                   })
    //                           );
    //                         },
    //                         child: Row(
    //                           children: [
    //                             Text('Edit About Me',style: setTextStyle(8, FontWeight.w400),),
    //                             const Icon(
    //                               Icons.arrow_right,
    //                               size: 18,
    //                             )
    //                           ],
    //                         ),
    //                       )
    //                     ],
    //                   ),
    //                 ),
    //               ),
    //               Padding(
    //                 padding: const EdgeInsets.symmetric(vertical: 10),
    //                 child: Container(
    //                   decoration:containerBoader(),
    //                   child:  Padding(
    //                     padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
    //                     child: Row(
    //                       children: [
    //                         profileCircleItem(image: 'assets/profileIcons/appUpdate.png'),
    //                         const SizedBox(width: 10,),
    //                         Text('App Update Available',style: setTextStyle(12, FontWeight.w500),),
    //                         const Spacer(),
    //                         Text('v 2.0.290.12',style: setTextStyle(10, FontWeight.w500,appColorDarkRed),),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //               Padding(
    //                 padding: const EdgeInsets.symmetric(vertical: 10),
    //                 child: Container(
    //                   decoration:containerBoader(),
    //                   child:Padding(
    //                     padding: const EdgeInsets.symmetric(vertical: 10),
    //                     child: Column(
    //                       children: [
    //                         indicatorWithTitle(title: 'Professional Details'),
    //                         InkWell(
    //                           onTap: (){
    //                             nextScreen(context, const EmploymentDetails());
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/employeDetails.png',
    //                               'Employment Details'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                             nextScreen(context, const PersonalDetails());
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/personalDetails.png',
    //                               'Personal Details'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                           nextScreen(context, const ContactDetails());
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/contactDetails.png',
    //                               'Contact Details'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                           nextScreen(context, const QualificationExperience());
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/qualifications.png',
    //                               'Qualification & Experience',
    //                             visibilty: false
    //                           ),
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //               Padding(
    //                 padding: const EdgeInsets.symmetric(vertical: 10),
    //                 child: Container(
    //                   decoration: containerBoader(),
    //                   child:Padding(
    //                     padding: const EdgeInsets.symmetric(vertical: 10),
    //                     child: Column(
    //                       children: [
    //                         indicatorWithTitle(title: 'Recognition'),
    //                         InkWell(
    //                           onTap: (){
    //                             nextScreen(context, const Skills());
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/skills.png',
    //                               'Skills'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                             nextScreen(context, const Certification());
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/certificate.png',
    //                               'Certificate'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                             nextScreen(context, const VolunteerExperience());
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/volunteer.png',
    //                               'Volunteer Experience'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                           nextScreen(context, const MyPublication());
    //                           },
    //                           child: detailsItems(
    //                             'assets/profileIcons/publication.png', 'My Publication',),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                             nextScreen(context, const HonoursAwards());
    //                           },
    //                           child: detailsItems(
    //                             'assets/profileIcons/honour.png',
    //                               'Honour & Awards',
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/salary.png',
    //                               'Salary Details',
    //                             visibilty: false
    //                           ),
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //               Padding(
    //                 padding: const EdgeInsets.symmetric(vertical: 10),
    //                 child: Container(
    //                   decoration: containerBoader(),
    //                   child:Padding(
    //                     padding: const EdgeInsets.symmetric(vertical: 10),
    //                     child: Column(
    //                       children: [
    //                         indicatorWithTitle(title: 'More'),
    //                         InkWell(
    //                           onTap: (){
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/language.png',
    //                               'Languages'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/password.png',
    //                               'Update Password'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/help.png',
    //                               'Help & Support'
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                           },
    //                           child: detailsItems(
    //                             'assets/profileIcons/setting.png',
    //                               'Settings',
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                           },
    //                           child: detailsItems(
    //                             'assets/profileIcons/logout.png',
    //                               'Logout',
    //                           ),
    //                         ),
    //                         InkWell(
    //                           onTap: (){
    //                           },
    //                           child: detailsItems(
    //                               'assets/profileIcons/delete.png',
    //                               'Delete My Account',
    //                             visibilty: false
    //                           ),
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //             ],
    //           ),
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }

  detailsItems(itemImage, title, {visibilty = true}) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, top: 10, bottom: 0),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: profileCircleItem(image: itemImage),
          ),
          const SizedBox(
            width: 10,
          ),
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
                      Text(
                        title,
                        style: setTextStyle(12, FontWeight.w500),
                      ),
                      Image.asset(
                        'assets/profileIcons/arrow.png',
                        height: 20,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Visibility(
                    visible: visibilty,
                    child: const Divider(
                      color: Colors.grey,
                      thickness: 1,
                      height: 2,
                    )),
              ],
            ),
          )
        ],
      ),
    );
  }

  saveAbout() {
    editFunctions();
  }

  editFunctions() {
    if (_aboutFormKey.currentState!.validate()) {
      var jsonUpdateAboutMe = {'aboutMe': descriptionController.text};
      // AboutMeProvider.updateAbout();
      updateEmployeeDetails(context, Constants.userIdValue, jsonUpdateAboutMe)
          .then((val) {
        Provider.of<UpdateProvider>(context, listen: false)
            .updateAbout(context);
      });
      Navigator.pop(context);
    }
  }
}
