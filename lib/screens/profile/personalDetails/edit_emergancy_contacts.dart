import 'dart:convert';
import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/emergency_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/models/profileManagementsModels/relatationship_details_models.dart';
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
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';
class EditEmergencyContacts extends StatefulWidget {
  final bool edit;
  EmergencyContacts?  emergencyContactsDetails;
  EditEmergencyContacts({
    super.key,
    this.edit = false,
    this.emergencyContactsDetails,

  });

  @override
  State<EditEmergencyContacts> createState() => _EditEmergencyContactsState();
}

class _EditEmergencyContactsState extends State<EditEmergencyContacts> {
  final _emergencyFormKey = GlobalKey<FormState>();
  final List<String> salutationItems = [
    'a',
    'b',
    'c',
  ];
  final List<String> relationsItems = [
    'Father',
    'Mother',
    'Brother',
    'Sister',
    'Wife',
  ];

  late TextEditingController firstNameController,lastNameController,emailController,occupationController,mobileController;
  String? selectedStateValue,relationsSelectedStateValue;
  Country country= countries.firstWhere((element) => element.code == 'IN');


  late bool isSwitched = false, phoneError = false;
  late EmergencyContacts  employeeData;


  // ImageUpload
  String? base64Image;
  String proofTitle = 'Upload your Certificate';
  File? image;
  List imageFileList = [];
  Future pickImage(source, setState) async {
    try {
      var image1 = await ImagePicker().pickImage(source: source);
      if(image1 == null) return;
      final imageTemp = File(image1.path);
      List<int> imageBytes = imageTemp.readAsBytesSync();
      base64Image = base64Encode(imageBytes);
      List? path;

      setState(() {
        image = imageTemp;
        path = image!.path.split('/');
        proofTitle = path![path!.length-1].toString();
        imageFileList.add(File(image!.path));
      });
    } on PlatformException catch(e) {
      debugPrint('Failed to pick image: $e');
    }
  }


  // salutations
  List? selectedSalutations;
  final List<List<String>> salutationsList = [];
  late final SalutationsDetailsModels salutationsDetails;

  // relations
  List? selectedRelations ;
  final List<List<String>> relationsList = [];
  late final RelationShipsDetailsModels relationsDetails;


  @override
  void initState() {
    super.initState();

    if(widget.emergencyContactsDetails == null){
      firstNameController = TextEditingController();
      lastNameController = TextEditingController();
      emailController = TextEditingController();
      occupationController = TextEditingController();
      mobileController = TextEditingController();

      getSalutationsDetails().then((value){
        salutationsDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          salutationsList.add([val.code, val.sId]);
        }
        if(mounted) {
          setState(() {
          });
        }
      });

      getRelationsDetails().then((value){
        relationsDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          relationsList.add([val.code, val.sId]);
        }
        if(mounted) {
          setState(() {
          });
        }
      });

    }
    else{
      firstNameController = TextEditingController(text: widget.emergencyContactsDetails?.fName);
      lastNameController = TextEditingController(text: widget.emergencyContactsDetails?.lName);
      emailController = TextEditingController(text: widget.emergencyContactsDetails?.email);
      occupationController = TextEditingController(text: widget.emergencyContactsDetails?.occupation);
      mobileController = TextEditingController(text: widget.emergencyContactsDetails?.mobileNo);
      emailController = TextEditingController(text: widget.emergencyContactsDetails?.email);

      employeeData = widget.emergencyContactsDetails!;

      if(widget.emergencyContactsDetails?.makePrimary == 'true'){
        isSwitched = true;
      }
      else{
        isSwitched = false;
      }


      getSalutationsDetails().then((value){
        salutationsDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          salutationsList.add([val.code, val.sId]);
        }
        for(var salutations in salutationsList) {
          if(salutations[1] == employeeData.salutation?.id) {
            selectedSalutations = salutations;
            break;
          }

        }
        if(mounted) {
          setState(() {
          });
        }
      });

      getRelationsDetails().then((value){
        relationsDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          relationsList.add([val.code, val.sId]);
        }
        for(var relations in relationsList) {

          if(relations[1] == employeeData.relation?.id) {
            selectedRelations = relations;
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
          return  Scaffold(
            backgroundColor: Colors.white,
            appBar: getBackButtonAppBar(context, widget.emergencyContactsDetails != null ? 'Edit Emergency Contact' : 'Add Emergency Contact',),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Form(
                    key: _emergencyFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: (){
                            showDialog(context: context, builder: (context){
                              return AlertDialog(
                                title: const Text("Select a Image"),
                                titleTextStyle: setTextStyle(15, FontWeight.w500),
                                actionsOverflowButtonSpacing: 20,
                                actions: [
                                  InkWell(
                                    onTap: (){
                                      Navigator.pop(context);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text("Cancel", style: setTextStyle(15, FontWeight.w500),),),
                                  )
                                ],
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    InkWell(
                                        onTap: (){
                                          pickImage(ImageSource.camera,setState);
                                          Navigator.pop(context);
                                        },
                                        child: const Text("Take Photo...",)
                                    ),
                                    const SizedBox(height: 20,),
                                    InkWell(
                                      onTap: (){
                                        pickImage(ImageSource.gallery,setState);
                                        Navigator.pop(context);
                                      },
                                      child: Text("Choose Image From Gallery",
                                        style: setTextStyle(15, FontWeight.w500),),
                                    )
                                  ],
                                ),
                              );
                            });
                          },
                          child: CircleAvatar(
                            radius: 55,
                            backgroundColor: appColorYellow,
                            child: image == null?
                            CircleAvatar(
                                radius: 52,
                                backgroundColor: Colors.white,
                                child: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration:const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey
                                    ),
                                    child: const Image(image: AssetImage('assets/profileIcons/upload.png'),height: 25,)
                                )
                            ):
                            CircleAvatar(
                                radius: 52,
                                backgroundColor: appColorYellow,
                                foregroundImage: FileImage(File(image!.path))
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text('Upload File',style: setTextStyle(16, FontWeight.w500,appColorBlack.withOpacity(.50)),),
                        ),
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
                                      items: salutationsList.map(( item) =>
                                          DropdownMenuItem(
                                            value: item,
                                            child: Text(
                                              item[0], style: setTextStyle(14, FontWeight.w500),
                                            ),
                                          ))
                                          .toList(),
                                      hint: const Text('----'),
                                      value: selectedSalutations,
                                      onChanged: (value) {
                                        setState(() {
                                          selectedSalutations = value as List<String>;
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
                              textFieldTitle(title:'Salutation')
                            ],
                          ),
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: containerBorder(),
                              child: TextFormField(
                                controller: firstNameController,
                                cursorColor: Colors.black,
                                style: setTextStyle(14, FontWeight.w500),
                                decoration: editInputDecoration,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter Name';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            textFieldTitle(title:'First Name')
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
                                  controller: lastNameController,
                                  cursorColor: Colors.black,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Last Name';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              textFieldTitle(title:'Last Name')
                            ],
                          ),
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: containerBorder(),
                              child: TextFormField(
                                controller: occupationController,
                                cursorColor: Colors.black,
                                style: setTextStyle(14, FontWeight.w500),
                                decoration: editInputDecoration,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter Occupation';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            textFieldTitle(title:'Occupation')
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 25),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child:Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    IntlPhoneField(
                                      controller: mobileController,
                                      initialCountryCode: 'IN',
                                      dropdownIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                                        color:Colors.black,),
                                      showCountryFlag: false,
                                      cursorColor: Colors.black,
                                      textAlignVertical: TextAlignVertical.center,
                                      dropdownTextStyle: setTextStyle(13, FontWeight.w500),
                                      style: setTextStyle(13, FontWeight.w500),
                                      disableLengthCheck: true,
                                      autovalidateMode: AutovalidateMode.disabled,
                                      pickerDialogStyle: PickerDialogStyle(
                                          countryCodeStyle: setTextStyle(13, FontWeight.w500),
                                          countryNameStyle: setTextStyle(13, FontWeight.w500),
                                          padding: const EdgeInsets.symmetric(horizontal: 20),
                                          searchFieldPadding: const EdgeInsets.all(0),
                                          searchFieldCursorColor: Colors.black,
                                          listTileDivider: const Divider(height: 0,)
                                      ),
                                      decoration: const InputDecoration(
                                        enabled: false,
                                        isDense: true,
                                        enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                                        focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                                        labelStyle: TextStyle(color: Colors.grey),
                                      ),

                                      //validateMobile(pho),
                                      onChanged: (no){
                                        setState(() {
                                        });
                                      },
                                      onCountryChanged: (cntry){
                                        setState(() {
                                          if(mobileController.text.length > cntry.maxLength) {
                                            mobileController.text = mobileController.text.substring(0, cntry.maxLength);
                                          }
                                          country = cntry;
                                        });
                                      },
                                    ),
                                    Visibility(
                                      visible: phoneError,
                                      child: const Padding(
                                        padding: EdgeInsets.only(left: 15),
                                        child: Text(
                                            'Please enter phone no.',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            color: Colors.red
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              textFieldTitle(title:'Phone No')
                            ],
                          ),
                        ),


                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                                decoration: containerBorder(),
                                child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: DropdownButton2(
                                    underline: Container(),
                                    isExpanded: true,
                                    items: relationsList.map(( item) =>
                                        DropdownMenuItem(
                                          value: item,
                                          child: Text(
                                            item[0], style: setTextStyle(14, FontWeight.w500),
                                          ),
                                        ))
                                        .toList(),
                                    hint: const Text('----'),
                                    value: selectedRelations,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedRelations = value as List<String>;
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
                            textFieldTitle(title:'Relationship Type')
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
                                  controller: emailController,
                                  cursorColor: Colors.black,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (email){
                                    if(email!.isEmpty) return null;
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
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Make Primary',style: setTextStyle(16, FontWeight.w500),),
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Transform.scale(
                                scale: 0.8,
                                child: Switch(
                                  value: isSwitched,
                                  activeColor: Colors.white,
                                  activeTrackColor: appColorBlack,
                                  inactiveThumbColor: Colors.white,
                                  inactiveTrackColor: Colors.grey,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  onChanged: (value) async{
                                    //  print("togleVALUE@@@ : $value");
                                    setState(() {
                                      isSwitched = value;
                                    });
                                  },
                                ),
                              ),
                            )
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                          child: yellowRoundedButton(saveAbout, 'Save'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        });

  }
  saveAbout() {
    setState(() {
      phoneError = false;
    });
    if(mobileController.text.isEmpty) {
      phoneError = true;
      setState(() {});
    }
    if(_emergencyFormKey.currentState!.validate() && !phoneError){
      Map<String,String> jsonUserEditData = {
          'fName': firstNameController.text,
          'lName': lastNameController.text,
          'occupation': occupationController.text,
          'mobileNo': mobileController.text,
          'makePrimary': isSwitched.toString(),
          'tabName': 'emergencyContacts',
      };
      if(selectedSalutations != null) {
        jsonUserEditData.addAll({'salutation': selectedSalutations?[1]});
      }
      if(selectedRelations != null) {
        jsonUserEditData.addAll({'relation': selectedRelations?[1]});
      }
      if(emailController.text.isNotEmpty) {
        jsonUserEditData.addAll({'email': emailController.text});
      }

      if(widget.edit){
        jsonUserEditData.addAll({
          'editId': employeeData.id!
        });
      }
      updateDetailsWithImage(
          context,
          Constants.userIdValue,
          jsonUserEditData,
          path: APIPath.updateQualifications,
          filePath: image,
      ).then((val) {
        Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
        showSnackbar(context, 'data has been Updated.');
        Navigator.pop(context);
      });
    }
  }
}
