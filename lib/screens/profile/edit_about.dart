import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class EditAbout extends StatefulWidget {
  const EditAbout({super.key});

  @override
  State<EditAbout> createState() => _EditAboutState();
}

class _EditAboutState extends State<EditAbout> {
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController firstNameController,lastNameController,emailController,mobileController;
  Country country= countries.firstWhere((element) => element.code == 'IN');
  final List<String> items = [
    'a',
    'b',
    'c',
  ];
  String? selectedStateValue;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    emailController = TextEditingController();
    mobileController = TextEditingController();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, ''),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: appColorYellow,
                    child: CircleAvatar(
                        radius: 57,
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
                    padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                    child: Form(
                        key: _editFormKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10,bottom: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                                      border:Border.all(color: Colors.grey),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: DropdownButton2<String>(
                                        underline: Container(),
                                        isExpanded: true,
                                        items: items.map((String item) =>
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
                                  Positioned(
                                      top: -8,
                                      left: 15,
                                      child: Container(
                                          color: Colors.white,
                                          child: Text('Salutation',style: setTextStyle(13, FontWeight.w500),))
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(10)),
                                      border:Border.all(color: Colors.grey),
                                    ),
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
                                  Positioned(
                                      top: -8,
                                      left: 15,
                                      child: Container(
                                          color: Colors.white,
                                          child: Text('First Name',style: setTextStyle(13, FontWeight.w500),))
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(10)),
                                      border:Border.all(color: Colors.grey),
                                      // color: Colors.grey
                                    ),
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
                                  Positioned(
                                      top: -8,
                                      left: 15,
                                      child: Container(
                                          color: Colors.white,
                                          child: Text('Last Name',style: setTextStyle(13, FontWeight.w500),))
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(10)),
                                      border:Border.all(color: Colors.grey),
                                      // color: Colors.grey
                                    ),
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
                                  Positioned(
                                      top: -8,
                                      left: 15,
                                      child: Container(
                                          color: Colors.white,
                                          child: Text('Email',style: setTextStyle(13, FontWeight.w500),))
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(10)),
                                      border:Border.all(color: Colors.grey),
                                    ),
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
                                  Positioned(
                                      top: -8,
                                      left: 15,
                                      child: Container(
                                          color: Colors.white,
                                          child: Text('Phone No',style: setTextStyle(13, FontWeight.w500),))
                                  )
                                ],
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top:10,bottom: 20,left: 50,right: 50),
        child:  yellowRoundedButton(updateAdd, 'Add'),
      ),

    );
  }
  updateAdd() {

  }

}
