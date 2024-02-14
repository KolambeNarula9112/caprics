import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class VolunteerExperience extends StatefulWidget {
  const VolunteerExperience({super.key});

  @override
  State<VolunteerExperience> createState() => _VolunteerExperienceState();
}

class _VolunteerExperienceState extends State<VolunteerExperience> {
  List volunteerList = [
    {
      'organization_name': 'Organization Name',
      'desc': 'Lorem ipsum dolor sit amet consectetur. Maurisfringilla mattis fusce bibendum risus.'
    },
    {
      'organization_name': 'Organization Name',
      'desc': 'Lorem ipsum dolor sit amet consectetur. Maurisfringilla mattis fusce bibendum risus.'
    },
  ];
  final _volunteerFormKey = GlobalKey<FormState>();
  late TextEditingController organizationController,positionController,startDateController,endDateController,descriptionController;

  @override
  void initState() {
    super.initState();
    organizationController = TextEditingController();
    positionController = TextEditingController();
    startDateController = TextEditingController();
    endDateController = TextEditingController();
    descriptionController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Volunteer Experience'),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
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
                                    Positioned(top: -45, right: 15,
                                      child: InkWell(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          child: const Icon(Icons.close, size: 35, color: Colors.white,)),
                                    ),
                                    Container(
                                      decoration: const BoxDecoration(
                                        color:Colors.white,
                                        borderRadius: BorderRadius.vertical(top: Radius.circular(20),),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 18),
                                        child: Form(
                                          key: _volunteerFormKey,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const SizedBox(height: 20,),
                                              Text("Add Volunteer Experience", style: setTextStyle(20, FontWeight.w600)),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 25),
                                                child: Stack(
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Container(
                                                      decoration: containerBoader(),
                                                      child: TextFormField(
                                                        controller: organizationController,
                                                        cursorColor: Colors.black,
                                                        style: setTextStyle(14, FontWeight.w500),
                                                        decoration: editInputDecoration,
                                                        validator: (value) {
                                                          if (value!.isEmpty) {
                                                            return 'Please enter Organization';
                                                          }
                                                          return null;
                                                        },
                                                      ),
                                                    ),
                                                    textFieldTitle(title:'Organization')
                                                  ],
                                                ),
                                              ),
                                              Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Container(
                                                    decoration: containerBoader(),
                                                    child: TextFormField(
                                                      controller: positionController,
                                                      cursorColor: Colors.black,
                                                      style: setTextStyle(14, FontWeight.w500),
                                                      decoration: editInputDecoration,
                                                      validator: (value) {
                                                        if (value!.isEmpty) {
                                                          return 'Please enter Position/Role';
                                                        }
                                                        return null;
                                                      },
                                                    ),
                                                  ),
                                                  textFieldTitle(title:'Position/Role')
                                                ],
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 25),
                                                child: Stack(
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Container(
                                                      decoration: containerBoader(),
                                                      child: TextFormField(
                                                        controller: startDateController,
                                                        style: TextStyle(color: appColorBlack,),
                                                        decoration:
                                                        withIconInputDecoration(
                                                          const ImageIcon(
                                                            AssetImage("assets/profileIcons/calender.png"),
                                                            color: Colors.grey,
                                                          ),),
                                                        readOnly: true,
                                                        onTap: () async {
                                                          DateTime? pickedDate = await showDatePicker(
                                                              context: context,
                                                              initialDate: DateTime.now(),
                                                              firstDate: DateTime(1900),
                                                              lastDate: DateTime.now());

                                                          if (pickedDate != null) {
                                                            String formattedDate =
                                                            DateFormat('dd-MMM-yyyy').format(pickedDate);
                                                            setState(() {
                                                              startDateController.text = formattedDate; //set output date to TextField value.
                                                            });
                                                          } else {
                                                            print("Date is not selected");
                                                          }
                                                        },
                                                      ),
                                                    ),
                                                    textFieldTitle(title:'Start Date')
                                                  ],
                                                ),
                                              ),
                                              Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Container(
                                                    decoration: containerBoader(),
                                                    child: TextFormField(
                                                      controller: endDateController,
                                                      style: TextStyle(color: appColorBlack,),
                                                      decoration:
                                                      withIconInputDecoration(
                                                        const ImageIcon(
                                                          AssetImage("assets/profileIcons/calender.png"),
                                                          color: Colors.grey,
                                                        ),),
                                                      readOnly: true,
                                                      onTap: () async {
                                                        DateTime? pickedDate = await showDatePicker(
                                                            context: context,
                                                            initialDate: DateTime.now(),
                                                            firstDate: DateTime(1900),
                                                            lastDate: DateTime.now());

                                                        if (pickedDate != null) {
                                                          String formattedDate =
                                                          DateFormat('dd-MMM-yyyy').format(pickedDate);
                                                          setState(() {
                                                            endDateController.text = formattedDate; //set output date to TextField value.
                                                          });
                                                        } else {
                                                          print("Date is not selected");
                                                        }
                                                      },
                                                    ),
                                                  ),
                                                  textFieldTitle(title:'End Date')
                                                ],
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 25),
                                                child: Stack(
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Container(
                                                      decoration: containerBoader(),
                                                      child: TextFormField(
                                                        controller: descriptionController,
                                                        cursorColor: Colors.black,
                                                        style: setTextStyle(14, FontWeight.w500),
                                                        decoration: editInputDecoration,
                                                        validator: (value) {
                                                          if (value!.isEmpty) {
                                                            return 'Please enter Description';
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
                                                  child: yellowRoundedButton(saveFunction, 'Save'),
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
                    child: Align(
                        alignment: Alignment.center,
                        child: addButtonWithCenter(context: context)
                    ),
                  ),
                  const SizedBox(height: 20,),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: volunteerList.length,
                    itemBuilder: (context, index) {
                      final volunteerItem = volunteerList[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          width: double.infinity,
                          decoration: containerWithYellowBg(),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 15),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Image.asset('assets/profileIcons/edit.png',height: 12,),
                                    const SizedBox(width: 10,),
                                    Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 12,),
                                  ],
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 8,
                                      width: 8,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: appColorYellow
                                      ),
                                    ),
                                    const SizedBox(width: 8,),
                                    Flexible(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(volunteerItem['organization_name'],style: setTextStyle(13, FontWeight.w600),),
                                          Text('Title , 2023-2024',style: setTextStyle(13, FontWeight.w600),),
                                          Text(volunteerItem['desc'],
                                            style: setTextStyle(12, FontWeight.w400),),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                // Row(
                                //   crossAxisAlignment: CrossAxisAlignment.start,
                                //   children: [
                                //     Container(
                                //       height: 12,
                                //       width: 12,
                                //       decoration: BoxDecoration(
                                //           shape: BoxShape.circle,
                                //           color: appColorYellow
                                //       ),
                                //     ),
                                //     const SizedBox(width: 8,),
                                //     Flexible(
                                //       child: Column(
                                //         crossAxisAlignment: CrossAxisAlignment.start,
                                //         children: [
                                //           Text('Title',style: setTextStyle(13, FontWeight.w600),),
                                //           Text('Publisher',style: setTextStyle(13, FontWeight.w400),),
                                //           Row(
                                //             children: [
                                //               Text('Date:',style: setTextStyle(11, FontWeight.w600),),
                                //               Text('12-01-2023',style: setTextStyle(11, FontWeight.w400),),
                                //             ],
                                //           ),
                                //           Row(
                                //             children: [
                                //               Text('Author:',style: setTextStyle(11, FontWeight.w600),),
                                //               Text('Jack Jones',style: setTextStyle(11, FontWeight.w400),),
                                //             ],
                                //           ),
                                //           Text('Lorem ipsum dolor sit amet consectetur. Mauris fringilla mattis fusce bibendum risus.',
                                //             style: setTextStyle(9, FontWeight.w400),),
                                //         ],
                                //       ),
                                //     )
                                //   ],
                                // ),
                              ],
                            )


                            // Row(
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     Container(
                            //       decoration: BoxDecoration(
                            //           borderRadius: const BorderRadius.all(Radius.circular(12)),
                            //           color: appColorBlack.withOpacity(.50)
                            //       ),
                            //       child: Padding(
                            //         padding: const EdgeInsets.all(8.0),
                            //         child: Image.asset(identificationsItem['image'],height: 45,),
                            //       ),
                            //     ),
                            //     const SizedBox(width: 12,),
                            //     Column(
                            //       crossAxisAlignment: CrossAxisAlignment.start,
                            //       children: [
                            //         Text(identificationsItem['certificate_name'],style: setTextStyle(12, FontWeight.w600),),
                            //         Text('Organization ,2023',style: setTextStyle(9, FontWeight.w400),),
                            //         const SizedBox(height: 15,),
                            //         Container(
                            //           padding: const EdgeInsets.only(left: 16,right: 16,top: 3,bottom: 3),
                            //           decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                            //           child: Text('View',style: setTextStyle(12, FontWeight.w500),),
                            //
                            //         ),
                            //
                            //       ],
                            //     )
                            //   ],
                            // ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          )
      ),
    );
  }
  saveFunction() {

  }
}


