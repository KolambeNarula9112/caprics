import 'package:caprics/models/profileManagementsModels/address_type_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/get_employee_details_service.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddAddress extends StatefulWidget {
  final bool edit;
  Address?  addressDetails;
  AddAddress({
    this.addressDetails,
    this.edit = false,
    super.key
  });

  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {

  final _addressFormKey = GlobalKey<FormState>();
  final List<String> addressTypeItems = [
    'permanent address',
    'corresponding address',
  ];
  late TextEditingController
      zipCodeController,
      countryController,
      cityController,
      stateController,
      areaController,
      street1Controller,
      street2Controller;
  String? selectedStateValue;




  // address
  List? selectedAddress;
  late Address  addressData;
  late final AddressTypeDetailsModels addressTypeDetails;
  final List<List<String>> addressList = [];




  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if(widget.addressDetails == null){
      zipCodeController = TextEditingController();
      countryController = TextEditingController();
      stateController = TextEditingController();
      cityController = TextEditingController();
      areaController = TextEditingController();
      street1Controller = TextEditingController();
      street2Controller = TextEditingController();

      getAddressTypeDetails().then((value){
        addressTypeDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          addressList.add([val.code, val.sId]);
        }
        if(mounted) {
          setState(() {
          });
        }
      });
    }
    else{
      addressData = widget.addressDetails!;
      zipCodeController = TextEditingController(text: '${addressData.zipCode}');
      countryController = TextEditingController(text: '${addressData.country}');
      stateController = TextEditingController(text: '${addressData.state}');
      cityController = TextEditingController(text: '${addressData.city}');
      areaController = TextEditingController(text: '${addressData.area}');
      street1Controller = TextEditingController(text: '${addressData.street1}');
      street2Controller = TextEditingController(text: '${addressData.street2}');

      getAddressTypeDetails().then((value){
        addressTypeDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          addressList.add([val.code, val.sId]);
        }
        for(var address in addressList) {
          if(address[1] == addressData.addressType?.id) {
            selectedAddress = address;
            break;
          }
        }
        if(mounted) {
          setState(() {
          });
        }
      });
    }



  }
  @override
  Widget build(BuildContext context) {
    return Consumer<UpdateProvider>(
        builder: (context,value,child){
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: getBackButtonAppBar(context, 'Add Address',),
            body: SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Form(
                      key: _addressFormKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10,bottom: 25),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                    decoration: containerBorder(),
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: DropdownButton2(
                                        underline: Container(),
                                        isExpanded: true,
                                        items: addressList.map(( item) =>
                                            DropdownMenuItem(
                                              value: item,
                                              child: Text(
                                                item[0], style: setTextStyle(14, FontWeight.w500),
                                              ),
                                            ))
                                            .toList(),
                                        hint: const Text('----'),
                                        value: selectedAddress,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedAddress = value as List<String>;
                                          });
                                        },
                                        buttonStyleData: const ButtonStyleData(
                                          padding: EdgeInsets.only(left: 0, right: 0),
                                          elevation: 2,
                                        ),
                                        iconStyleData: const IconStyleData(
                                          icon: Icon(Icons.keyboard_arrow_down,),
                                          iconSize: 25,
                                          iconEnabledColor: Colors.black,
                                          iconDisabledColor: Colors.grey,
                                        ),
                                        dropdownStyleData: DropdownStyleData(
                                          padding: const EdgeInsets.only(left: 0, right: 0,),
                                          maxHeight: 200,
                                          decoration: const BoxDecoration(color: Colors.grey,),
                                          scrollbarTheme: ScrollbarThemeData(
                                            radius: const Radius.circular(40),
                                            thickness: MaterialStateProperty.all<double>(6),
                                            thumbVisibility: MaterialStateProperty.all<bool>(true),
                                          ),
                                        ),
                                        menuItemStyleData:
                                        const MenuItemStyleData(height: 40, padding: EdgeInsets.only(left: 14, right: 14),
                                        ),
                                      ),
                                    )
                                ),
                                textFieldTitle(title:'Address Type')
                              ],
                            ),
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child: TextFormField(
                                  controller: zipCodeController,
                                  cursorColor: Colors.black,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Zip Code';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              textFieldTitle(title:'Zip Code')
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
                                    controller: countryController,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter Country';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title:'Country')
                              ],
                            ),
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child: TextFormField(
                                  controller: cityController,
                                  cursorColor: Colors.black,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter City';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              textFieldTitle(title:'City')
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
                                    controller: stateController,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter State';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title:'State')
                              ],
                            ),
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child: TextFormField(
                                  controller: areaController,
                                  cursorColor: Colors.black,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Area';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              textFieldTitle(title:'Area')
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
                                    controller: street1Controller,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter Street 1';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title:'Street 1')
                              ],
                            ),
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child: TextFormField(
                                  controller: street2Controller,
                                  cursorColor: Colors.black,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Street 2';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              textFieldTitle(title:'Street 2')
                            ],
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                            child: yellowRoundedButton(addFunction, 'Add'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ))
            ,
          );
        });

  }
  addFunction() {
    if(_addressFormKey.currentState!.validate()){
      var jsonUserEditData = {
        'addressType': selectedAddress?[1],
        'zipCode': zipCodeController.text,
        'country': countryController.text,
        'city': cityController.text,
        'state': stateController.text,
        'area': areaController.text,
        'street1': street1Controller.text,
        'street2': street2Controller.text,
        'tabName': 'address',
      };
      if(widget.edit){
        jsonUserEditData.addAll({
          'editId': addressData.id
        });
      }
      updateEmployeeDetails(
          context,
          Constants.userIdValue,
          jsonUserEditData,
          path: APIPath.updateQualifications
      ).then((val) {
        Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
        showSnackbar(context, 'data has been Update.');
        Navigator.pop(context);
      });

    }
  }
}
