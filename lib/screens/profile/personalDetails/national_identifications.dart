import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NationalIdentifications extends StatefulWidget {
  const NationalIdentifications({super.key});

  @override
  State<NationalIdentifications> createState() => _NationalIdentificationsState();
}

class _NationalIdentificationsState extends State<NationalIdentifications> {
  List identificationsList = [
    {
      'name': 'Jacob Jones',
      'id_number': '123456789',
      'country': 'india',
      'issueDate': '12-jan-2024',
      'expireDate': '12-Feb-2024',
    },
    {
      'name': 'Jacob Jones',
      'id_number': '6666666',
      'country': 'india',
      'issueDate': '12-jan-2024',
      'expireDate': '12-Feb-2024',
    },
    {
      'name': 'Jacob Jones',
      'id_number': '5555555555',
      'country': 'india',
      'issueDate': '12-jan-2024',
      'expireDate': '12-Feb-2024',
    },
  ];
  final _identityFormKey = GlobalKey<FormState>();
  late TextEditingController idNumberController,issueDateController,expireDateController;
  final List<String> idTypeItems = [
    'Aadhar Card',
    'PAN Card',
  ];
  String? countryName,idTypeStateValue;
  @override
  void initState() {
    super.initState();
    idNumberController = TextEditingController();
    issueDateController = TextEditingController();
    expireDateController = TextEditingController();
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
                showModalBottomSheet(
                    isScrollControlled: true,
                    backgroundColor: Colors.white,
                    context: context,
                    builder: (context) => StatefulBuilder(
                        builder: (context,setState){
                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned(
                                top: -45,
                                right: 15,
                                child: InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Icon(Icons.close, size: 35, color: Colors.white,)),
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                  color:Colors.white,
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 18),
                                  child: Form(
                                    key: _identityFormKey,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(height: 20,),
                                        Text("Add National Identifiers", style: setTextStyle(20, FontWeight.w600)),
                                        Padding(
                                          padding: const EdgeInsets.only(top:20,bottom: 25),
                                          child: Stack(
                                            clipBehavior: Clip.none,
                                            children: [
                                              Container(
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.all(Radius.circular(10)),
                                                    border:Border.all(color: Colors.grey),
                                                  ),
                                                  child: InkWell(
                                                    onTap: (){
                                                      showCountryPicker(
                                                        context: context,
                                                        showPhoneCode: false,
                                                        onSelect: (Country country){
                                                          setState(() {
                                                            countryName = (country.displayNameNoCountryCode);
                                                          });

                                                          // print('Select_country@@@: $countryName');
                                                        },
                                                        countryListTheme: CountryListThemeData(
                                                          bottomSheetHeight: 500,
                                                          // Optional. Sets the border radius for the bottomsheet.
                                                          borderRadius: const BorderRadius.only(
                                                            topLeft: Radius.circular(20),
                                                            topRight: Radius.circular(20),
                                                          ),
                                                          // Optional. Styles the search field.
                                                          inputDecoration: InputDecoration(
                                                            labelText: 'Search',
                                                            hintText: 'Start typing to search',
                                                            prefixIcon: const Icon(Icons.search),
                                                            border: OutlineInputBorder(
                                                              borderSide: BorderSide(
                                                                color: const Color(0xFF8C98A8).withOpacity(0.2),
                                                              ),
                                                            ),
                                                          ),
                                                          // Optional. Styles the text in the search field
                                                          searchTextStyle: const TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 18,
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(top: 15,bottom: 15,left: 20,right: 5),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text(countryName != null ? countryName.toString() :'Select Nationality' ,
                                                            style: setTextStyle(14, FontWeight.w500),),
                                                          Icon(Icons.keyboard_arrow_down)
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                              ),
                                              Positioned(
                                                  top: -8,
                                                  left: 15,
                                                  child: Container(
                                                      color: Colors.white,
                                                      child: Text('Country',style: setTextStyle(13, FontWeight.w500),))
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
                                                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                                                    border:Border.all(color: Colors.grey),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(5),
                                                    child: DropdownButton2<String>(
                                                      underline: Container(),
                                                      isExpanded: true,
                                                      items: idTypeItems.map((String item) =>
                                                          DropdownMenuItem<String>(
                                                            value: item,
                                                            child: Text(
                                                              item, style: setTextStyle(14, FontWeight.w500),
                                                              // overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ))
                                                          .toList(),
                                                      value: idTypeStateValue,
                                                      onChanged: (String? value) {
                                                        setState(() {
                                                          idTypeStateValue = value;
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
                                                      child: Text('Id Type',style: setTextStyle(13, FontWeight.w500),))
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
                                                  controller: idNumberController,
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
                                                      child: Text('Id Number',style: setTextStyle(13, FontWeight.w500),))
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
                                                  controller: issueDateController,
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
                                                        issueDateController.text = formattedDate; //set output date to TextField value.
                                                      });
                                                    } else {
                                                      print("Date is not selected");
                                                    }
                                                  },
                                                ),
                                              ),
                                              Positioned(
                                                  top: -8,
                                                  left: 15,
                                                  child: Container(
                                                      color: Colors.white,
                                                      child: Text('Issue Date',style: setTextStyle(13, FontWeight.w500),))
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
                                                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                                                  border:Border.all(color: Colors.grey),
                                                ),
                                                child: TextFormField(
                                                  controller: expireDateController,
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
                                                        expireDateController.text = formattedDate; //set output date to TextField value.
                                                      });
                                                    } else {
                                                      print("Date is not selected");
                                                    }
                                                  },
                                                ),
                                              ),
                                              Positioned(
                                                  top: -8,
                                                  left: 15,
                                                  child: Container(
                                                      color: Colors.white,
                                                      child: Text('Expiry Date',style: setTextStyle(13, FontWeight.w500),))
                                              )
                                            ],
                                          ),
                                        ),
                                        Align(alignment: Alignment.center,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                                            child: yellowRoundedButton(saveAbout, 'Save'),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        })
                );
              },
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.only(left: 5,right: 5),
                  width: MediaQuery.of(context).size.width*.20,
                  decoration:containerBoader(context,fontColor: appColorYellow),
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
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount:identificationsList.length ,
              itemBuilder: (context, index){
                final identificationsItem = identificationsList[index];
                return  Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(child: Text(identificationsItem['name'], style: setTextStyle(13, FontWeight.w500),overflow: TextOverflow.ellipsis,)),
                              const Spacer(),
                              Container(
                                width: MediaQuery.of(context).size.width*.2,
                                decoration: containerBoader(context,fontColor: appColorYellow),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 5,bottom: 5),
                                  child: Text('Aadhar Card',style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                                ),
                              ),
                              IconButton(
                                  visualDensity: VisualDensity(horizontal: -4,vertical: -4),
                                  onPressed: (){},
                                  icon: Icon(Icons.edit_outlined)
                              ),
                              IconButton(
                                  visualDensity: VisualDensity(horizontal: -4,vertical: -4),
                                  onPressed: (){},
                                  icon: Icon(Icons.delete)
                              ),
                            ],
                          ),
                          Text(identificationsItem['id_number'], style: setTextStyle(13, FontWeight.w500),),
                          Text('India', style: setTextStyle(13, FontWeight.w500),),
                          Row(
                            children: [
                              Text('Start Date:', style: setTextStyle(11, FontWeight.w500),),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(identificationsItem['issueDate'], style: setTextStyle(11, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                              ),
                              Text('Expiry Date:', style: setTextStyle(11, FontWeight.w500),),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(identificationsItem['expireDate'], style: setTextStyle(11, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },

            ),

          ],
        ),
      ),
    );
  }
  saveAbout() {

  }
}
