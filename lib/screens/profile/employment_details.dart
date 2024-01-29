import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

import 'edit_about.dart';

class EmploymentDetails extends StatefulWidget {
  const EmploymentDetails({super.key});

  @override
  State<EmploymentDetails> createState() => _EmploymentDetailsState();
}

class _EmploymentDetailsState extends State<EmploymentDetails> {
  List managerList = [
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'role': "Supervisor",
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'role': "Supervisor",
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'role': "Supervisor",
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'role': "Supervisor",
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'role': "Supervisor",
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'role': "Supervisor",
    },

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Employment Details'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                    elevation: 15,
                    shadowColor: Colors.white,
                    color: Colors.white,
                    surfaceTintColor: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15,right: 15,top: 15,bottom: 15),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 35,
                            backgroundColor: appColorYellow,
                            child: CircleAvatar(
                                radius: 33,
                                backgroundImage: AssetImage('assets/images/course.png'),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Jacob Jones',style: setTextStyle(16, FontWeight.w600),),
                                Text('Senior Coordinator',style: setTextStyle(12, FontWeight.w400),),
                                Text('Designation , Department',style: setTextStyle(10, FontWeight.w400,)),
                                Text('Branch Name',style: setTextStyle(10, FontWeight.w400,)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )

                ),
              ),
              Padding(
                  padding: const EdgeInsets.only(top: 15, bottom: 20),
                  child: employDetailsRacks('Date of Joinings', '30 Jan 2024')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: employDetailsRacks('Staff No.', '123456789')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: employDetailsRacks('Employment Grade', 'Grade')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: employDetailsRacks('Employment Type', 'Full-Time')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: employDetailsRacks('Status', 'Active',true,appColorGreen)),
              Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: employDetailsRacks('Contract Start Date', '30 Jan 2024')),
              Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: employDetailsRacks('Contract End Date', '30 Jan 2024')),
              employDetailsRacks('Probation Period', '6 Months',false),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text('Managers',style: setTextStyle(16, FontWeight.w700),),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: GridView.builder(
                    scrollDirection: Axis.vertical,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: managerList.length,
                    // The length Of the array
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 15,
                      childAspectRatio: 1,
                      mainAxisSpacing: 10,
                    ),
                    // The size of the grid box
                    itemBuilder: (context, index) {
                      final item = managerList[index];

                      return Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: appColorYellow),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundImage: AssetImage(item['image']),
                            ),
                            SizedBox(height: 5,),
                            Text(item['name'],style: setTextStyle(12, FontWeight.w600),overflow: TextOverflow.ellipsis,),
                            Text(item['role'],style: setTextStyle(10, FontWeight.w500,Colors.black.withOpacity(.50)),),
                          ],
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
  employDetailsRacks(title,desc,[visibilty = true,fontColor = Colors.black,]){
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20,right:20,bottom: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,style: setTextStyle(16, FontWeight.w600),),
              Text(desc,style: setTextStyle(12, FontWeight.w400,fontColor.withOpacity(.70)),)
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
