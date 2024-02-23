import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/screens/profile/personalDetails/edit_personaldetails.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
class PersonalDetails extends StatefulWidget {
  EmployeeDetailsModels?  employeeDetailsModels;
  PersonalDetails({
    this.employeeDetailsModels,
    super.key
  });

  @override
  State<PersonalDetails> createState() => _PersonalDetailsState();
}

class _PersonalDetailsState extends State<PersonalDetails> {
  List identifierSlides = [
    {
      'name': 'Jacob Jones',
      'number': '123456789',
      'country': 'India',
      'start': '12-Jan-2024 - ',
      'end': '18-jan-2025',
      'identity': 'aadhar Card',
    },
    {
      'name': 'Deep',
      'number': '123456789',
      'country': 'India',
      'start': '12-Jan-2024 - ',
      'end': '18-jan-2025',
      'identity': 'Pan Card',
    },
    {
      'name': 'Jacob Jones',
      'number': '123456789',
      'country': 'India',
      'start': '12-Jan-2024 - ',
      'end': '18-jan-2025',
      'identity': 'aadhar Card',
    },
  ];
  List emergencyContactList = [
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'mobile': "+91123456789",
      'email': "abc123@gmail.com",
      'primary': true,
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'mobile': "+91123456789",
      'email': "abc123@gmail.com",
      'primary': false,
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'mobile': "+91123456789",
      'email': "abc123@gmail.com",
      'primary': false,
    },
  ];

  int currentIndex = 0;

  late EmployeeDetailsModels  data;

  personalDetailEdit(){
   nextScreen(context, EditPersonalDetails(employeeDetailsModels: data));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Personal Details', edit: true, editFunction:personalDetailEdit ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Consumer<UpdateProvider>(
              builder: (context,value,child){
                if(value.employeeDetails != null) {
                  data = value.employeeDetails!;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: appColorYellow,
                          child: CircleAvatar(
                            radius: 57,
                            backgroundImage: NetworkImage(Constants.capricsUploadsAPI+ (value.employeeDetails?.staff?.userId!.profilePic ?? '')),
                            //       child:Container(
                            //       padding: EdgeInsets.all(2),
                            //   decoration:BoxDecoration(
                            //       shape: BoxShape.circle,
                            //       color: Colors.black.withOpacity(.60)
                            //   ),
                            //   child:const Image(image: AssetImage('assets/icons/camera.png'),height: 35,) ,
                            // )
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text('${data.staff?.userId?.fName} ${data.staff?.userId?.lName}',style: setTextStyle(16, FontWeight.w600),),
                        ),
                      ),
                      Padding(
                          padding: const EdgeInsets.only(top: 5,),
                        //  child: employDetailsRacks('assets/profileIcons/dob.png',( data.staff?.dob != null)  ?  DateFormat('dd-MMM-yyyy').format(DateTime.parse('${data.staff?.dob}')) : 'null',
                          child: employDetailsRacks('assets/profileIcons/dob.png','Date of Birth', ( data.staff?.dob != null)  ?  DateFormat('dd-MMM-yyyy').format(DateTime.parse('${data.staff?.dob}')) : 'null',
                          )
                      ),
                      Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: employDetailsRacks('assets/profileIcons/gender.png','Gender', '${data.staff?.gender?.code}')),
                      employDetailsRacks('assets/profileIcons/blood.png','Blood Group', '${data.staff?.bloodGroup?.code}'),
                      Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: employDetailsRacks('assets/profileIcons/flag.png','Nationality', '${data.staff?.nationality?.code}')),
                      employDetailsRacks('assets/profileIcons/marital.png','Marital Status', '${data.staff?.maritalStatus?.code}'),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,),
                        child:  employDetailsRacks('assets/profileIcons/childreen.png','No. of Children', '${data.staff?.noOfChildren}',false),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
                        child: Text('National Identifiers',style: setTextStyle(16, FontWeight.w600),),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        child:(data.staff?.nationalIdentifiers == null || data.staff?.nationalIdentifiers?.length == 0)
                            ? Align(
                              alignment: Alignment.center,
                              child: Text('NationalIdentifications Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                            : Column(
                              children: [
                                CarouselSlider.builder(
                                  itemCount: data.staff?.nationalIdentifiers?.length,
                                  itemBuilder: (context, index, currentIndex) {
                                    final itemIdentifier = data.staff?.nationalIdentifiers?[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 20,left: 20,bottom: 10),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: containerBorder(),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text('${data.staff?.userId?.fName} ${data.staff?.userId?.lName}', style: setTextStyle(13, FontWeight.w500),),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(itemIdentifier!.idNumber.toString(), style: setTextStyle(13, FontWeight.w500),),
                                                  itemIdentifier.idType != null
                                                      ? Container(
                                                    width: MediaQuery.of(context).size.width*.2,
                                                    decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(top: 5,bottom: 5),
                                                      child: Text(itemIdentifier.idType.toString(),style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                                                    ),
                                                  )
                                                      : Container()
                                                ],
                                              ),
                                              Text(itemIdentifier.country.toString(), style: setTextStyle(13, FontWeight.w500),),
                                              itemIdentifier.issueDate != null
                                                  ? Text(
                                                '${DateFormat('dd-MMM-yyyy').format(DateTime.parse('${itemIdentifier.issueDate}'))}'
                                                    ' - ${DateFormat('dd-MMM-yyyy').format(DateTime.parse('${itemIdentifier.expiryDate}'))}'
                                                ,style: setTextStyle(13, FontWeight.w500),)
                                                  : const Text('')
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  options: CarouselOptions(
                                    viewportFraction: 1.0,
                                    aspectRatio: 18/6,
                                    autoPlay: false,
                                    //  autoPlay: currentIndex !=2? true: false,
                                    reverse: false,
                                    enableInfiniteScroll: false,
                                    autoPlayInterval: const Duration(seconds: 3),
                                    autoPlayAnimationDuration: const Duration(milliseconds: 1000),
                                    onPageChanged: (index, reason) {
                                      setState(() {
                                        currentIndex = index;
                                      });
                                    },
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.center,
                                  child: DotsIndicator(
                                    decorator: DotsDecorator(
                                        activeColor:const Color.fromRGBO(21, 22, 23, 1),
                                        color: const Color.fromRGBO(227, 227, 227, 1),
                                        // size: const Size(10, 12),
                                        // activeSize: const Size(32,5),
                                        activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4),),
                                        spacing: const EdgeInsets.symmetric(horizontal: 3)
                                    ),
                                    dotsCount: int.parse('${data.staff?.nationalIdentifiers!.length}'),
                                    //  data.staff?.nationalIdentifiers!.length,
                                    position: currentIndex,
                                  ),
                                ),
                              ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
                        child: Text('Emergency Contact',style: setTextStyle(16, FontWeight.w600),),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        child:(value.employeeDetails?.staff?.emergencyContacts == null || value.employeeDetails?.staff?.emergencyContacts!.length == 0)
                            ? Align(
                              alignment: Alignment.center,
                              child: Text('EmergencyContacts Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                            : GridView.builder(
                                scrollDirection: Axis.vertical,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: data.staff?.emergencyContacts!.length,
                                gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 5,
                                  childAspectRatio: 15/19,
                                  mainAxisSpacing: 8,
                                ),
                                itemBuilder: (context, index) {
                                  final emergencyItem = data.staff?.emergencyContacts![index];
                                  return Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(color: appColorYellow),
                                        borderRadius: BorderRadius.circular(10)
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 5,right: 5),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              emergencyItem?.makePrimary == "true"  ?
                                              Container(
                                                width: MediaQuery.of(context).size.width*.1,
                                                decoration: containerWithBgBoader(context,fontColor: appColorGreen),
                                                child: Padding(
                                                  padding: const EdgeInsets.only(top: 2,bottom: 2),
                                                  child: Text('Primary',style: setTextStyle(5, FontWeight.w600),textAlign: TextAlign.center,),
                                                ),
                                              ) :
                                              Container(),
                                              Container(
                                                width: MediaQuery.of(context).size.width*.1,
                                                decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                                                child: Padding(
                                                  padding: const EdgeInsets.only(top: 2,bottom: 2),
                                                  child: Text('${emergencyItem?.relation?.code}',style: setTextStyle(5, FontWeight.w600),textAlign: TextAlign.center,),
                                                ),
                                              ),
                                            ],
                                          ),
                                          CircleAvatar(
                                            radius: 25,
                                            backgroundImage: NetworkImage(Constants.capricsUploadsAPI+ (emergencyItem?.profilePic ?? '')),
                                          ),
                                          const SizedBox(height: 5,),
                                          Text('${emergencyItem?.fName} ${emergencyItem?.lName}',style: setTextStyle(12, FontWeight.w600),overflow: TextOverflow.ellipsis,),
                                          Text('${emergencyItem!.mobileNo}',style: setTextStyle(8, FontWeight.w500,Colors.black.withOpacity(.60)),),
                                          Text('${emergencyItem.email}',style: setTextStyle(8, FontWeight.w500,Colors.black.withOpacity(.60)),textAlign: TextAlign.center,),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                      ),

                    ],
                  );
                }
                return Center(child: CircularProgressIndicator(color: appColorYellow,),);
              }
          ),

        ),
      ),
    );
  }
  employDetailsRacks(titleImage,title,desc,[visibilty = true,fontColor = Colors.black,]){
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20,right:20,bottom: 10),
          child: Row(
            children: [
              Image.asset(titleImage,height: 20,),
              const SizedBox(width: 10,),
              Text(title,style: setTextStyle(15, FontWeight.w500),),
              const Spacer(),
              Text(desc,style: setTextStyle(12, FontWeight.w500,fontColor.withOpacity(.70)),)
            ],
          ),
        ),
        Visibility(
            visible: visibilty,
            child: Divider(color: Colors.black.withOpacity(.10), thickness: 1, height: 2,))
      ],
    );
  }
}
