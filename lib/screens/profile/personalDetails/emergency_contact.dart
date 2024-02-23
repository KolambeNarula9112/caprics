import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/screens/profile/personalDetails/edit_emergancy_contacts.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
  Widget build(BuildContext context) {
    return Consumer<UpdateProvider>(
        builder: (context,value,child){
          employeeData = value.employeeDetails!;
          return  SingleChildScrollView(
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
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                    child:(value.employeeDetails?.staff?.emergencyContacts == null || value.employeeDetails?.staff?.emergencyContacts!.length == 0)
                        ? Align(alignment: Alignment.center,
                          child: Text('EmergencyContacts Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                        : GridView.builder(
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
                                    backgroundColor: Colors.grey,
                                    backgroundImage: NetworkImage(Constants.capricsUploadsAPI + (emergencyItem.profilePic ?? '')),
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
                                            nextScreen(context, EditEmergencyContacts(emergencyContactsDetails: emergencyItem,edit: true,));
                                          },
                                          child: Image.asset('assets/profileIcons/edit.png')),
                                      const SizedBox(width: 15,),
                                      InkWell(
                                          onTap: (){
                                            deleteEmergencyData(emergencyItem);
                                          },
                                          child: Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,)),
                                    ],
                                  ),
                                  const SizedBox(height: 10,),
                                ],
                              ),
                            );
                          })
                  ),
                ],
              ),
            ),
          );
        });
  }
  deleteEmergencyData(contactItem){
    var jsonUserEditData = {
      'tabName': 'emergencyContacts',
      'delId': contactItem?.id,
    };
    updateEmployeeDetails(
        context,
        Constants.userIdValue,
        jsonUserEditData,
        path: APIPath.updateQualifications
    ).then((val) {
      Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
      showSnackbar(context, 'data has been deleted.');
      // Navigator.pop(context);
    });
  }
}
