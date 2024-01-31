import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
class AddEmergencyContacts extends StatefulWidget {
  const AddEmergencyContacts({super.key});

  @override
  State<AddEmergencyContacts> createState() => _AddEmergencyContactsState();
}

class _AddEmergencyContactsState extends State<AddEmergencyContacts> {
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
  bool isSwitched = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    emailController = TextEditingController();
    occupationController = TextEditingController();
    mobileController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Add Emergency Contact',),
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
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: appColorYellow,
                    child: CircleAvatar(
                        radius: 58,
                        backgroundColor: Colors.white,
                        child:Container(
                          padding: const EdgeInsets.all(2),
                          decoration:const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey
                          ),
                          child:const Image(image: AssetImage('assets/profileIcons/upload.png'),height: 30,) ,
                        )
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
                            decoration: containerBoader(),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: DropdownButton2<String>(
                                underline: Container(),
                                isExpanded: true,
                                items: salutationItems.map((String item) =>
                                    DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item, style: setTextStyle(14, FontWeight.w500),
                                        // overflow: TextOverflow.ellipsis,
                                      ),
                                    ))
                                    .toList(),
                                value: selectedStateValue,
                                onChanged: (String? value) {
                                  setState(() {
                                    selectedStateValue = value;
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
                        decoration: containerBoader(),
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
                          decoration: containerBoader(),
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
                        decoration: containerBoader(),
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
                          decoration: containerBoader(),
                          child:IntlPhoneField(
                            controller: mobileController,
                            initialCountryCode: 'IN',
                            dropdownIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                              color:Colors.black,),
                            showCountryFlag: false,
                            cursorColor: Colors.white,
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
                        ),
                        textFieldTitle(title:'Phone No')
                      ],
                    ),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                          decoration: containerBoader(),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: DropdownButton2<String>(
                              underline: Container(),
                              isExpanded: true,
                              items: relationsItems.map((String item) =>
                                  DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item, style: setTextStyle(14, FontWeight.w500),
                                      // overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                                  .toList(),
                              value: relationsSelectedStateValue,
                              onChanged: (String? value) {
                                setState(() {
                                  relationsSelectedStateValue = value;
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
                          decoration: containerBoader(),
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
                             // SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
                             // sharedPreferences.setBool(Constants.authToggle, isSwitched);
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
  }
  saveAbout() {

  }
}
