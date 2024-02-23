import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/screens/profile/contactDetails/edit_contact_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ContactDetails extends StatefulWidget {
  EmployeeDetailsModels?  employeeDetailsModels;
  ContactDetails({
    this.employeeDetailsModels,
    super.key
  });

  @override
  State<ContactDetails> createState() => _ContactDetailsState();
}

class _ContactDetailsState extends State<ContactDetails> {

  late EmployeeDetailsModels  employeeData;

  personalDetailEdit(){
    nextScreen(context, EditContactDetails(employeeDetailsModels: employeeData,));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Contact Details', edit: true, editFunction:personalDetailEdit ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Consumer<UpdateProvider>(
                    builder: (context,value,child){
                  if(value.employeeDetails != null) {
                    employeeData = value.employeeDetails!;
                    return  Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.mail),
                                const SizedBox(width: 15,),
                                Text('${employeeData.staff?.userId?.email}',style: setTextStyle(15, FontWeight.w400),)
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Row(
                                children: [
                                  const Icon(Icons.call),
                                  const SizedBox(width: 15,),
                                  Text('${employeeData.staff?.userId?.mobileNumber}',style: setTextStyle(15, FontWeight.w400),)
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Image.asset('assets/profileIcons/telephone.png',height: 22,),
                                const SizedBox(width: 15,),
                                Text('${employeeData.staff?.homePhone}',style: setTextStyle(15, FontWeight.w400),)
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.only(top: 15,bottom: 25),
                              child: Divider(color: Colors.grey, thickness: 1, height: 2,),
                            ),
                            Text('Address',style: setTextStyle(18, FontWeight.w600),),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              child: (employeeData.staff?.address == null || employeeData.staff?.address!.length == 0)
                                  ?  Align(
                                  alignment: Alignment.center,
                                  child: Text('Address Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                                  : ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: employeeData.staff?.address?.length,
                                itemBuilder: (context, index){
                                  final addressItem = employeeData.staff?.address?[index];
                                  return  Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                                          color:appColorYellow.withOpacity(.30)
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: MediaQuery.of(context).size.width*.3,
                                            decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                                            child: Padding(
                                              padding: const EdgeInsets.only(top: 8,bottom: 8,right: 10,left: 10),
                                              child: Text('${addressItem?.addressType?.code}',style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                                            ),
                                          ),
                                          const SizedBox(height: 10,),
                                          Text(
                                            '${addressItem?.street1}'
                                                ' ${addressItem?.street2}'
                                                ' ${addressItem?.area}'
                                                ' ${addressItem?.city}'
                                                ' ${addressItem?.state}'
                                                ' ${addressItem?.zipCode}'
                                            ,style: setTextStyle(15, FontWeight.w500),)
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      }
                      return Center(child: CircularProgressIndicator(color: appColorYellow,),);
                    }
          ),
        ),
      ),
    ),
    );

  }
}
