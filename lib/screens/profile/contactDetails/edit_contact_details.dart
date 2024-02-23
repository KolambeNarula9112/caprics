import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'add_address.dart';

class EditContactDetails extends StatefulWidget {
  final EmployeeDetailsModels  employeeDetailsModels;
  const EditContactDetails({
    required this.employeeDetailsModels,
    super.key});

  @override
  State<EditContactDetails> createState() => _EditContactDetailsState();
}

class _EditContactDetailsState extends State<EditContactDetails> {
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController emailController,phoneNumberController,homeNumberController;
  late EmployeeDetailsModels  employeeData;

  @override
  void initState() {
    super.initState();
    employeeData = widget.employeeDetailsModels;
    emailController = TextEditingController(text: '${employeeData.staff?.userId?.email}');
    phoneNumberController = TextEditingController(text: '${employeeData.staff?.userId?.mobileNumber}');
    homeNumberController = TextEditingController(text: '${employeeData.staff?.homePhone}');

  }
  @override
  Widget build(BuildContext context) {
    return Consumer<UpdateProvider>(
        builder: (context,value,child){
          return  Scaffold(
            backgroundColor: Colors.white,
            appBar: getBackButtonAppBar(context, 'Contact Details'),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top:10,bottom: 70,left: 20,right: 20),
                      child: Form(
                          key: _editFormKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: containerBorder(),
                                    child: TextFormField(
                                      controller: emailController,
                                      cursorColor: Colors.black,
                                      style: setTextStyle(14, FontWeight.w500),
                                      decoration: editInputDecoration,
                                      validator: (email){
                                        if(email!.isEmpty) return 'Please enter email';
                                        return RegExp(
                                            r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                            .hasMatch(email)
                                            ? null
                                            : "Please enter a valid email";
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title:'Email')
                                ],
                              ),
                              const SizedBox(height: 25,),
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: containerBorder(),
                                    child: TextFormField(
                                      controller: phoneNumberController,
                                      cursorColor: Colors.black,
                                      keyboardType: TextInputType.number,
                                      style: setTextStyle(14, FontWeight.w500),
                                      decoration: editInputDecoration,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please enter Phone Number';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title:'Phone No')
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 25),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      decoration: containerBorder(),
                                      child: TextFormField(
                                        controller: homeNumberController,
                                        cursorColor: Colors.black,
                                        keyboardType: TextInputType.number,
                                        style: setTextStyle(14, FontWeight.w500),
                                        decoration: editInputDecoration,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'Please enter Home Number';
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                    textFieldTitle(title:' Home Phone No')
                                  ],
                                ),
                              ),
                              InkWell(
                                onTap: (){
                                  nextScreen(context, AddAddress());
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
                              Text('Address',style: setTextStyle(18, FontWeight.w600),),
                              Padding(
                                padding: const EdgeInsets.only(top: 15),
                                child:(value.employeeDetails?.staff?.address == null || value.employeeDetails?.staff?.address!.length == 0)
                                    ? Align(
                                    alignment: Alignment.center,
                                    child: Text('Address Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                                    : ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: value.employeeDetails?.staff?.address?.length,
                                  itemBuilder: (context, index){
                                    final addressItem = value.employeeDetails?.staff?.address?[index];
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
                                            Row(
                                              children: [
                                                Container(
                                                  width: MediaQuery.of(context).size.width*.3,
                                                  decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(top: 8,bottom: 8,right: 10,left: 10),
                                                    child: Text('${addressItem?.addressType?.code}',style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                                                  ),
                                                ),
                                                const Spacer(),
                                                InkWell(
                                                    onTap: (){
                                                      nextScreen(context, AddAddress(addressDetails: addressItem,edit: true,));
                                                    },
                                                    child: Image.asset('assets/profileIcons/edit.png')),
                                                const SizedBox(width: 15,),
                                                InkWell(
                                                    onTap: (){
                                                      deleteAddressData(addressItem);
                                                    },
                                                    child: Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,)),
                                              ],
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
                          )),
                    ),
                  ],
                ),
              ),
            ),

            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            floatingActionButton: Padding(
              padding: const EdgeInsets.only(top:20,bottom: 10,left: 40,right: 40),
              child:  yellowRoundedButton(saveData, 'Save'),
            ),
          );
        });



  }
  saveData() {
    if(_editFormKey.currentState!.validate()){
      var jsonUserEditData = {
        'email': emailController.text,
        'mobileNumber': phoneNumberController.text,
        'homePhone': homeNumberController.text,
      };
      updateEmployeeDetails(
        context,
        Constants.userIdValue,
        jsonUserEditData,
      ).then((val) {
        Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
        Navigator.pop(context);
      });

    }
  }
  deleteAddressData(addressItem){
    var jsonUserEditData = {
      'tabName': 'address',
      'delId': addressItem?.id,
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
