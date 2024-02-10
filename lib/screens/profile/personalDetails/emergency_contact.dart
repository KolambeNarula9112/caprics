import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/emergency_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/models/profileManagementsModels/relatationship_details_models.dart';
import 'package:caprics/screens/profile/personalDetails/add_emergency_contacts.dart';
import 'package:caprics/screens/profile/personalDetails/edit_emergancy_contacts.dart';
import 'package:caprics/services/profileManagement/get_employee_details_service.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EmergencyContact extends StatefulWidget {
  final EmployeeDetailsModels  employeeDetailsModels;
  const EmergencyContact({
    required this.employeeDetailsModels,
    super.key});

  @override
  State<EmergencyContact> createState() => _EmergencyContactState();
}

class _EmergencyContactState extends State<EmergencyContact> {
  late EmployeeDetailsModels  employeeData;



  @override
  void initState() {
    super.initState();
    employeeData = widget.employeeDetailsModels; // not done

  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
        child: Column(
          children: [
            InkWell(
              onTap: (){
              //  nextScreen(context, AddEmergencyContacts(employeeDetailsModels: employeeData,));
                nextScreen(context, EditEmergencyContacts());
              },
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.only(left: 5,right: 5),
                  width: MediaQuery.of(context).size.width*.20,
                  decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text('+',style: setTextStyle(20, FontWeight.w500),),
                      Text('Add',style: setTextStyle(15, FontWeight.w500),)
                    ],
                  ),

                ),
              ),
            ),
            const SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
              child: GridView.builder(
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: employeeData.staff?.emergencyContacts!.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 5,
                    childAspectRatio: 10/12,
                    mainAxisSpacing: 8,
                  ),
                  itemBuilder: (context, index) {
                    final emergencyItem = employeeData.staff?.emergencyContacts![index];
                    return Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: appColorYellow),
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 5,right: 5,top: 5),
                            child: Row(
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
                                    child: Text('${emergencyItem!.relation?.code}',style: setTextStyle(5, FontWeight.w600),textAlign: TextAlign.center,),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CircleAvatar(
                            radius: 25,
                          //  backgroundImage: AssetImage(emergencyItem['image']),
                          ),
                          const SizedBox(height: 5,),
                          Text('${emergencyItem.fName} ${emergencyItem.lName}',style: setTextStyle(12, FontWeight.w600),overflow: TextOverflow.ellipsis,),
                          Text('${emergencyItem.mobileNo}',style: setTextStyle(8, FontWeight.w500,Colors.black.withOpacity(.60)),),
                          Text('${emergencyItem.email}',style: setTextStyle(8, FontWeight.w500,Colors.black.withOpacity(.60)),textAlign: TextAlign.center,),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(color: Colors.grey, thickness: 1, height: 2,),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                  onTap: (){
                                    nextScreen(context, EditEmergencyContacts(emergencyContactsDetails: emergencyItem,));
                                  },
                                  child: Image.asset('assets/profileIcons/edit.png')),
                              const SizedBox(width: 15,),
                              Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,),
                            ],
                          ),
                          const SizedBox(height: 10,),
                        ],
                      ),
                    );
                  }),
            ),

          ],
        ),
      ),
    );
  }
  saveAbout() {

  }
}
