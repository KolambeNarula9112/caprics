import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'edit_qualifications.dart';

class QualificationExperience extends StatefulWidget {
  final EmployeeDetailsModels  employeeDetailsModels;
  const QualificationExperience({
    required this.employeeDetailsModels,
    super.key
  });

  @override
  State<QualificationExperience> createState() => _QualificationExperienceState();
}

class _QualificationExperienceState extends State<QualificationExperience> {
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

  qualificationDetailEdit(){
   nextScreen(context, EditQualification(employeeDetailsModels: data,));
  }

  late EmployeeDetailsModels  data;
  @override
  void initState() {
    super.initState();
    data = widget.employeeDetailsModels;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Qualification & Experience', edit: true, editFunction:qualificationDetailEdit ),
      body:  SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Years of Experience',style: setTextStyle(15, FontWeight.w500),),
                        Text('${data.staff?.yearsOfExperience}',style: setTextStyle(13, FontWeight.w400),),
                      ],
                    ),
                  ),
                  Text('Qualification',style: setTextStyle(17, FontWeight.w600),),
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: data.staff?.qualification?.length != null
                       ? ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: data.staff?.qualification?.length ,
                          itemBuilder: (context, index){
                            final identificationsItem = data.staff?.qualification?[index];
                            return  Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child:  Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                                    color:appColorYellow.withOpacity(.30)
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('${identificationsItem?.school}',style: setTextStyle(12, FontWeight.w600),),
                                    Text('${identificationsItem?.degree?.code}',style: setTextStyle(12, FontWeight.w400),),
                                    Text(
                                        '${DateFormat('yyyy').format(DateTime.parse('${identificationsItem?.startDate}'))}'
                                        '- ${DateFormat('yyyy').format(DateTime.parse('${identificationsItem?.endDate}'))}',
                                      style: setTextStyle(12, FontWeight.w400),),
                                    Text('${identificationsItem?.score}',style: setTextStyle(12, FontWeight.w400),),
                                  ],
                                ),
                              ),
                            );
                          },
                    )
                       : Align(
                        alignment: Alignment.center,
                        child: Text('Qualification Data is Empty',style: setTextStyle(13, FontWeight.w400),)),
                  ),
                  Text('Experience',style: setTextStyle(17, FontWeight.w600),),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: data.staff?.experience!.length != null
                        ?  ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: data.staff?.experience!.length,
                            itemBuilder: (context, index){
                              final experienceListItem = data.staff?.experience![index];
                              return  Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child:  Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                                      color:appColorYellow.withOpacity(.30)
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('${experienceListItem?.title}',style: setTextStyle(12, FontWeight.w600),),
                                      Row(
                                        children: [
                                          Text('Employment Name-',style: setTextStyle(12, FontWeight.w500),),
                                          Text('${experienceListItem?.employerName}',style: setTextStyle(12, FontWeight.w400),),
                                        ],
                                      ),
                                      Text(
                                        '${DateFormat('yyyy').format(DateTime.parse('${experienceListItem?.startDate}'))}'
                                            '- ${DateFormat('yyyy').format(DateTime.parse('${experienceListItem?.endDate}'))}',
                                        style: setTextStyle(12, FontWeight.w400),),
                                      Text('${experienceListItem?.location}',style: setTextStyle(12, FontWeight.w400),),
                                    ],
                                  ),
                                ),
                              );
                            },
                    )
                        : Align(
                        alignment: Alignment.center,
                        child: Text('Experience Data is Empty',style: setTextStyle(13, FontWeight.w400),)),
                  ),
                ],
              ),
            ),
          )
      ),
    );
  }
}
