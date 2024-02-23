import 'dart:convert';
import 'dart:io';
import 'package:caprics/models/profileManagementsModels/blood_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/models/profileManagementsModels/gender_details_models.dart';
import 'package:caprics/models/profileManagementsModels/marital_details_models.dart';
import 'package:caprics/models/profileManagementsModels/nationality_details_models.dart';
import 'package:caprics/services/profileManagement/get_employee_details_service.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as Path;
import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class BasicDetails extends StatefulWidget {
  final EmployeeDetailsModels  employeeDetailsModels;
  const BasicDetails({
    required this.employeeDetailsModels,
    super.key
  });

  @override
  State<BasicDetails> createState() => _BasicDetailsState();
}

class _BasicDetailsState extends State<BasicDetails> {
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController dobController,childreenController;
  final List<String> bloodItems = [
    'O+',
    'O-',
    'A+',
    'A-',
    'AB',
    'B+',
    'B-',
  ];
  final List<String> maitalStatusItems = [
    'Unmarried ',
    'Married',
  ];


  String? bloodSelectedStateValue,countryName,maitalStatusStateValue;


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


  late EmployeeDetailsModels  employeeData;
  // gender
  List? selectedGender = [];
  final List<List<String>> genderList = [];
  late final GenderDetailsModels genderDetails;

  // bloodGroup
  List? selectedBloodGroup = [];
  final List<List<String>> bloodGroupList = [];
  late final BloodGroupDetailsModels bloodGroupDetails;

  // maritalGroup
  List? selectedMarital = [];
  final List<List<String>> maritalList = [];
  late final MaritalDetailsModels maritalDetails;

  // nationality
  // maritalGroup
  List? selectedNationality = [];
  final List<List<String>> nationalityList = [];
  late final NationalityDetailsModels nationalityDetails;

  @override
  void initState() {
    super.initState();
    employeeData = widget.employeeDetailsModels;
    getGenderDetails().then((value){
      genderDetails = value;
      for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
        genderList.add([val.code, val.sId]);
      }
      for(var genderGroup in genderList) {
        if(genderGroup[1] == employeeData.staff?.gender?.id) {
          selectedGender = genderGroup;
          break;
        }
      }
      if(mounted) {
        setState(() {
        });
      }
    });

    getBloodGroupDetails().then((value){
      bloodGroupDetails = value;
      for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
        bloodGroupList.add([val.code, val.sId]);
      }
      for(var bloodGroup in bloodGroupList) {
        if(bloodGroup[1] == employeeData.staff?.bloodGroup?.id) {
          selectedBloodGroup = bloodGroup;
          break;
        }
      }
      if(mounted) {
        setState(() {
        });
      }
    });

    getMaritalDetails().then((value){
      maritalDetails = value;
      for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
        maritalList.add([val.code, val.sId]);
      }
      for(var maritalGroup in maritalList) {
        if(maritalGroup[1] == employeeData.staff?.maritalStatus?.id) {
          selectedMarital = maritalGroup;
          break;
        }
      }
      if(mounted) {
        setState(() {
        });
      }
    });

    getNationalityDetails().then((value){
      nationalityDetails = value;
      for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
        nationalityList.add([val.code, val.sId]);
      }
      for(var nationalityGroup in nationalityList) {
        if(nationalityGroup[1] == employeeData.staff?.nationality?.id) {
          selectedNationality = nationalityGroup;
          break;
        }
      }
      if(mounted) {
        setState(() {
        });
      }
    });

    dobController = TextEditingController(text:DateFormat('dd-MMM-yyyy').format(DateTime.parse('${employeeData.staff?.dob}')));
    childreenController = TextEditingController(text:employeeData.staff!.noOfChildren.toString());
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<UpdateProvider>(
        builder: (context,value,child){
          return  SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20,),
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
                  padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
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
                                  controller: dobController,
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
                                        dobController.text = formattedDate; //set output date to TextField value.
                                      });
                                    } else {
                                      print("Date is not selected");
                                    }
                                  },
                                ),
                              ),
                              textFieldTitle(title:'DOB')
                            ],
                          ),
                          // Stack(
                          //   clipBehavior: Clip.none,
                          //   children: [
                          //     Container(
                          //       decoration: containerBoader(),
                          //       child:
                          //
                          //       TextFormField(
                          //         controller: dobController,
                          //         cursorColor: Colors.black,
                          //         style: setTextStyle(14, FontWeight.w500),
                          //         decoration: editInputDecoration,
                          //         validator: (value) {
                          //           if (value!.isEmpty) {
                          //             return 'Please enter Name';
                          //           }
                          //           return null;
                          //         },
                          //       ),
                          //     ),
                          //     textFieldTitle(title:'DOB')
                          //   ],
                          // ),

                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 25),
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
                                        items: genderList.map(( item) =>
                                            DropdownMenuItem(
                                              value: item,
                                              child: Text(
                                                item[0], style: setTextStyle(14, FontWeight.w500),
                                              ),
                                            ))
                                            .toList(),
                                        hint: const Text('----'),
                                        value: selectedGender,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedGender = value as List<String>;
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
                                textFieldTitle(title:'Gender')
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
                                      items: bloodGroupList.map(( item) =>
                                          DropdownMenuItem(
                                            value: item,
                                            child: Text(
                                              item[0], style: setTextStyle(14, FontWeight.w500),
                                            ),
                                          ))
                                          .toList(),
                                      hint: const Text('----'),
                                      value: selectedBloodGroup,
                                      onChanged: (value) {
                                        setState(() {
                                          selectedBloodGroup = value as List<String>;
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
                              textFieldTitle(title:'Blood Group')
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 25),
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
                                        items: nationalityList.map(( item) =>
                                            DropdownMenuItem(
                                              value: item,
                                              child: Text(
                                                item[0], style: setTextStyle(14, FontWeight.w500),
                                              ),
                                            ))
                                            .toList(),
                                        hint: const Text('----'),
                                        value: selectedNationality,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedNationality = value as List<String>;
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
                                textFieldTitle(title:'Nationality')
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
                                    child:   DropdownButton2(
                                      underline: Container(),
                                      isExpanded: true,
                                      items: maritalList.map(( item) =>
                                          DropdownMenuItem(
                                            value: item,
                                            child: Text(
                                              item[0], style: setTextStyle(14, FontWeight.w500),
                                            ),
                                          ))
                                          .toList(),
                                      hint: const Text('----'),
                                      value: selectedMarital,
                                      onChanged: (value) {
                                        setState(() {
                                          selectedMarital = value as List<String>;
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
                              textFieldTitle(title:'Marital Status')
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
                                    controller: childreenController,
                                    cursorColor: Colors.black,
                                    keyboardType: TextInputType.number,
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
                                textFieldTitle(title:'No. of Children')
                              ],
                            ),
                          ),
                          yellowRoundedButton(nextFunction, 'Next'),
                        ],
                      )),
                ),
              ],
            ),
          );
        });
  }
  nextFunction() {
    if(_editFormKey.currentState!.validate() && image != null){
      Map<String,String> jsonUserEditData = {
        'dob': dobController.text,
       // 'gender': selectedGender?[1],
        'bloodGroup': selectedBloodGroup?[1],
        'nationality': selectedNationality?[1],
        'maritalStatus': selectedMarital?[1],
        'noOfChildren': childreenController.text,
      };
      updateDetailsWithImage(
          context,
          Constants.userIdValue,
          jsonUserEditData,
          filePath: image,
          imageFile: 'profilePic'
      ).then((val) {
        Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
        Navigator.pop(context);
      });

    }
  }
}

