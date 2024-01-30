import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/profile/personalDetails/edit_personaldetails.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
class PersonalDetails extends StatefulWidget {
  const PersonalDetails({super.key});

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
  personalDetailEdit(){
    nextScreen(context, const EditPersonalDetails());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Personal Details', edit: true, editFunction:personalDetailEdit ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: appColorYellow,
                  child: CircleAvatar(
                      radius: 57,
                      backgroundImage: AssetImage('assets/images/course.png'),
                      child:Container(
                      padding: EdgeInsets.all(2),
                  decoration:BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(.60)
                  ),
                  child:const Image(image: AssetImage('assets/icons/camera.png'),height: 35,) ,
                )
                  ),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text('Alex Marshall',style: setTextStyle(16, FontWeight.w600,),),
                ),
              ),
              Padding(
                  padding: const EdgeInsets.only(top: 5, bottom: 10),
                  child: employDetailsRacks('assets/profileIcons/dob.png','Date of Birth', '30 Jan 2024')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: employDetailsRacks('assets/profileIcons/gender.png','Gender', 'male')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: employDetailsRacks('assets/profileIcons/blood.png','Blood Group', 'O+')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: employDetailsRacks('assets/profileIcons/flag.png','Nationality', 'Indian')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: employDetailsRacks('assets/profileIcons/marital.png','Marital Status', 'Married')),
              employDetailsRacks('assets/profileIcons/childreen.png','No. of Children', '1',false),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
                child: Text('National Identifiers',style: setTextStyle(16, FontWeight.w600),),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: CarouselSlider.builder(
                  itemCount: identifierSlides.length,
                  itemBuilder: (context, index, currentIndex) {
                    final itemIdentifier = identifierSlides[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 20,left: 20,bottom: 10),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(itemIdentifier['name'], style: setTextStyle(13, FontWeight.w500),),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(itemIdentifier['number'], style: setTextStyle(13, FontWeight.w500),),
                                  Container(
                                    width: MediaQuery.of(context).size.width*.2,
                                    decoration: containerBoader(context,fontColor: appColorYellow),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 5,bottom: 5),
                                      child: Text(itemIdentifier['identity'],style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                                    ),
                                  )
                                ],
                              ),
                              Text(itemIdentifier['country'], style: setTextStyle(13, FontWeight.w500),),
                              Text(itemIdentifier['start']+itemIdentifier['end'], style: setTextStyle(13, FontWeight.w500),),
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
              ),
              Align(
                alignment: Alignment.center,
                child: DotsIndicator(
                  decorator: DotsDecorator(
                      activeColor:const Color.fromRGBO(21, 22, 23, 1),
                      color: const Color.fromRGBO(227, 227, 227, 1),
                     // size: const Size(10, 12),
                     // activeSize: const Size(32,5),
                      activeShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      spacing: const EdgeInsets.symmetric(horizontal: 3)
                  ),
                  dotsCount: identifierSlides.length,
                  position: currentIndex,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
                child: Text('Emergency Contact',style: setTextStyle(16, FontWeight.w600),),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: GridView.builder(
                    scrollDirection: Axis.vertical,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: emergencyContactList.length,
                    // The length Of the array
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 5,
                      childAspectRatio: 17/19,
                      mainAxisSpacing: 8,
                    ),
                    // The size of the grid box
                    itemBuilder: (context, index) {
                      final emergencyItem = emergencyContactList[index];

                      return Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: appColorYellow),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5,right: 5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  emergencyItem['primary']  ?
                                  Container(
                                    width: MediaQuery.of(context).size.width*.1,
                                    decoration: containerBoader(context,fontColor: appColorGreen),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 2,bottom: 2),
                                      child: Text('Primary',style: setTextStyle(5, FontWeight.w600),textAlign: TextAlign.center,),
                                    ),
                                  ) :
                                  Container(),
                                  Container(
                                    width: MediaQuery.of(context).size.width*.1,
                                    decoration: containerBoader(context,fontColor: appColorYellow),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 2,bottom: 2),
                                      child: Text('Mother',style: setTextStyle(5, FontWeight.w600),textAlign: TextAlign.center,),
                                    ),
                                  ),
                                ],
                              ),
                              CircleAvatar(radius: 25, backgroundImage: AssetImage(emergencyItem['image']),),
                              const SizedBox(height: 5,),
                              Text(emergencyItem['name'],style: setTextStyle(12, FontWeight.w600),overflow: TextOverflow.ellipsis,),
                              Text(emergencyItem['mobile'],style: setTextStyle(8, FontWeight.w500,Colors.black.withOpacity(.60)),),
                              Text(emergencyItem['email'],style: setTextStyle(8, FontWeight.w500,Colors.black.withOpacity(.60)),),
                            ],
                          ),
                        ),
                      );
                    }),
              ),
            ],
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
              SizedBox(width: 10,),
              Text(title,style: setTextStyle(15, FontWeight.w500),),
              Spacer(),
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
