import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EmploymentDetails extends StatefulWidget {
  EmployeeDetailsModels?  employeeDetailsModels;
  EmploymentDetails({
    this.employeeDetailsModels,
    super.key,
  });



  @override
  State<EmploymentDetails> createState() => _EmploymentDetailsState();
}

class _EmploymentDetailsState extends State<EmploymentDetails> {

  late EmployeeDetailsModels  data;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Employment Details'),
      body: SafeArea(
        child: SingleChildScrollView(
          child:Consumer<UpdateProvider>(
              builder: (context,value,child){
                if(value.employeeDetails != null) {
                  data = value.employeeDetails!;
                  return Column(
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
                                      backgroundImage: NetworkImage(Constants.capricsUploadsAPI+ (data.staff?.userId!.profilePic ?? '')),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('${data.staff?.userId?.fName} ${data.staff?.userId?.lName}',style: setTextStyle(16, FontWeight.w600),),
                                        Text('${data.staff?.designationId?.name}',style: setTextStyle(12, FontWeight.w400),),
                                        Text('${data.staff?.departmentId?.departmentName}',style: setTextStyle(10, FontWeight.w400,)),
                                        Text('${data.staff?.branchId?.name}',style: setTextStyle(10, FontWeight.w400,)),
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
                          child: employDetailsRacks('Date of Joining',( data.staff?.doj != null)  ?  DateFormat('dd-MMM-yyyy').format(DateTime.parse('${data.staff?.doj}')) : 'null',
                          )
                      ),
                      Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: employDetailsRacks('Staff No.', 'null')),
                      Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: employDetailsRacks('Employment Grade', '${data.staff?.employmentGradeId?.code}')),
                      Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: employDetailsRacks('Employment Type','${data.staff?.employmentType?.code}')),
                      Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: employDetailsRacks('Status', '${data.staff?.status}',true,appColorGreen)),

                      if(data.staff?.employmentType?.code == 'Contract')
                        Column(
                          children: [
                            Padding(
                                padding: const EdgeInsets.only(bottom: 20),
                                child: employDetailsRacks('Contract Start Date',
                                    DateFormat('dd-MMM-yyyy').format(DateTime.parse('${data.staff?.contractStartDate}'))
                                )
                            ),
                            Padding(
                                padding: const EdgeInsets.only(bottom: 20),
                                child: employDetailsRacks('Contract End Date',
                                    DateFormat('dd-MMM-yyyy').format(DateTime.parse('${data.staff?.contractLastDate}'))
                                )

                            ),
                          ],
                        ),
                      employDetailsRacks('Probation Period', '${data.staff?.probationPeriod}',false),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text('Managers',style: setTextStyle(16, FontWeight.w700),),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child:(value.employeeDetails?.staff?.manager == null || value.employeeDetails?.staff?.manager!.length == 0)
                            ? Align(
                            alignment: Alignment.center,
                            child: Text('manager Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                            : GridView.builder(
                            scrollDirection: Axis.vertical,
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: data.staff?.manager?.length,
                            // The length Of the array
                            gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 15,
                              childAspectRatio: 1,
                              mainAxisSpacing: 10,
                            ),
                            // The size of the grid box
                            itemBuilder: (context, index) {
                              final item = data.staff?.manager?[index];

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
                                      backgroundColor: Colors.grey,
                                      //backgroundImage: NetworkImage(Constants.capricsUploadsAPI+ (data.staff?.userId!.profilePic ?? '')),
                                    ),
                                    const SizedBox(height: 5,),
                                    Text('${item!.manager}',style: setTextStyle(12, FontWeight.w600),overflow: TextOverflow.ellipsis,),
                                    Text('${item.managerType?.code}',style: setTextStyle(10, FontWeight.w500,Colors.black.withOpacity(.50)),),
                                  ],
                                ),
                              );
                            }),
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                      //   child: GridView.builder(
                      //       scrollDirection: Axis.vertical,
                      //       physics: const NeverScrollableScrollPhysics(),
                      //       shrinkWrap: true,
                      //       itemCount: data.staff?.manager?.length,
                      //       // The length Of the array
                      //       gridDelegate:
                      //       const SliverGridDelegateWithFixedCrossAxisCount(
                      //         crossAxisCount: 3,
                      //         crossAxisSpacing: 15,
                      //         childAspectRatio: 1,
                      //         mainAxisSpacing: 10,
                      //       ),
                      //       // The size of the grid box
                      //       itemBuilder: (context, index) {
                      //         final item = data.staff?.manager?[index];
                      //
                      //         return Container(
                      //           decoration: BoxDecoration(
                      //               border: Border.all(color: appColorYellow),
                      //               borderRadius: BorderRadius.circular(12)
                      //           ),
                      //           child: Column(
                      //             mainAxisAlignment: MainAxisAlignment.center,
                      //             children: [
                      //               CircleAvatar(
                      //                 radius: 25,
                      //                 backgroundColor: Colors.grey,
                      //                 //backgroundImage: NetworkImage(Constants.capricsUploadsAPI+ (data.staff?.userId!.profilePic ?? '')),
                      //               ),
                      //               const SizedBox(height: 5,),
                      //               Text('${item!.manager}',style: setTextStyle(12, FontWeight.w600),overflow: TextOverflow.ellipsis,),
                      //               Text('${item.managerType?.code}',style: setTextStyle(10, FontWeight.w500,Colors.black.withOpacity(.50)),),
                      //             ],
                      //           ),
                      //         );
                      //       }),
                      // ),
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
