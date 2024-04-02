import 'dart:convert';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/country_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/get_employee_details_service.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class NationalIdentifications extends StatefulWidget {
  final EmployeeDetailsModels  employeeDetailsModels;
  const NationalIdentifications({
    required this.employeeDetailsModels,
    super.key});

  @override
  State<NationalIdentifications> createState() => _NationalIdentificationsState();
}

class _NationalIdentificationsState extends State<NationalIdentifications> {

  final _identityFormKey = GlobalKey<FormState>();
  late TextEditingController idNumberController,issueDateController,expireDateController;
  final List<String> idTypeItems = [
    'Aadhaar Card',
    'PAN Card',
  ];
  String? countryName,idTypeStateValue;
  EmployeeDetailsModels?  employeeData;

  late CountryDetailsModels  countryDetailsModels;

  String? selectedCountry;
  String? selectedType;

  @override
  void initState() {
    super.initState();

    getCountryDetails().then((value){
      countryDetailsModels = value;
      if(mounted) {
        setState(() {
        });
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    return  Consumer<UpdateProvider>(
        builder: (context,value,child){
          employeeData = value.employeeDetails!;
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
              child: Column(
                children: [
                  InkWell(
                    onTap: (){
                      idNumberController = TextEditingController();
                      issueDateController = TextEditingController();
                      expireDateController = TextEditingController();
                      selectedCountry = countryDetailsModels.nationalIdentifiers![0].sId!;
                      selectedType = getIDTypes()[0];
                      commonBottomSheet();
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
                    padding: const EdgeInsets.only(top: 15),
                    child:(value.employeeDetails?.staff?.nationalIdentifiers == null || (value.employeeDetails?.staff?.nationalIdentifiers ??[]).isEmpty) ?
                    Align(
                        alignment: Alignment.center,
                        child: Text('Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: employeeData?.staff?.nationalIdentifiers?.length,
                            itemBuilder: (context, index){
                              final identificationsItem = employeeData?.staff?.nationalIdentifiers?[index];
                              debugPrint('find ### ${jsonEncode(identificationsItem)}');
                              return  Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Container(
                                  width: double.infinity,
                                  decoration: containerBorder(),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(
                                                child: Text('${employeeData?.staff?.userId?.fName} ${employeeData?.staff?.userId?.lName}',
                                                  style: setTextStyle(13, FontWeight.w500),overflow: TextOverflow.ellipsis,)),
                                            const Spacer(),
                                            (identificationsItem?.idType != null && (identificationsItem?.idType ?? '').isNotEmpty )?
                                            Container(
                                              width: MediaQuery.of(context).size.width*.2,
                                              decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                                              child: Padding(
                                                padding: const EdgeInsets.only(top: 5,bottom: 5),
                                                child: Text(identificationsItem!.idType!,style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                                              ),
                                            ):
                                            const SizedBox.shrink(),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 8.0),
                                              child: InkWell(
                                                  onTap: (){
                                                    idNumberController = TextEditingController(text:identificationsItem?.idNumber.toString() );
                                                    if(identificationsItem?.issueDate != null) {
                                                      issueDateController = TextEditingController(text:DateFormat('dd-MMM-yyyy').format(DateTime.parse('${identificationsItem?.issueDate}')));
                                                    } else {
                                                      issueDateController = TextEditingController();
                                                    }
                                                    if(identificationsItem?.expiryDate != null) {
                                                      expireDateController = TextEditingController(text:DateFormat('dd-MMM-yyyy').format(DateTime.parse('${identificationsItem?.expiryDate}')));
                                                    } else {
                                                      expireDateController = TextEditingController();
                                                    }
                                                    if(identificationsItem?.country != null && (identificationsItem?.country ?? '').isNotEmpty) {
                                                      selectedCountry = (identificationsItem?.country).toString();
                                                    }
                                                    selectedType = identificationsItem?.idType ?? '';
                                                   // selectedType = [identificationsItem.idType,identificationsItem.id];
                                                    commonBottomSheet(edit: true,identityId: identificationsItem);
                                                  },
                                                  child: Image.asset('assets/profileIcons/edit.png')),
                                            ),
                                            InkWell(
                                                onTap: (){
                                                  deleteIdentity(identificationsItem);
                                                },
                                                child: Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,)),
                                          ],
                                        ),
                                        (identificationsItem?.idNumber != null && (identificationsItem?.idNumber ?? '').isNotEmpty)?
                                        Text((identificationsItem?.idNumber).toString(), style: setTextStyle(13, FontWeight.w500),):
                                        const SizedBox.shrink(),
                                        (identificationsItem?.country != null && (identificationsItem?.country ?? '').isNotEmpty)?
                                        Text('${identificationsItem?.country}', style: setTextStyle(13, FontWeight.w500),):
                                        const SizedBox.shrink(),
                                        Row(
                                          children: [
                                            identificationsItem?.issueDate != null ?
                                            Row(
                                              children: [
                                                Text('Start Date:', style: setTextStyle(11, FontWeight.w500),),
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 5),
                                                  child: Text(
                                                    DateFormat('dd-MMM-yyyy').format(DateTime.parse('${identificationsItem?.issueDate}')),
                                                    style: setTextStyle(11, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                                                ),
                                              ],
                                            ):
                                            const SizedBox.shrink(),
                                            identificationsItem?.expiryDate != null?
                                            Row(
                                              children: [
                                                Text('Expiry Date:', style: setTextStyle(11, FontWeight.w500),),
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 5),
                                                  child: Text(
                                                    DateFormat('dd-MMM-yyyy').format(DateTime.parse('${identificationsItem?.expiryDate}')),
                                                    style: setTextStyle(11, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                                                ),
                                              ],
                                            ):
                                            const SizedBox.shrink()

                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },

                    ),
                  ),

                ],
              ),
            ),
          );
        });
  }
  deleteIdentity(identityItem){
    var jsonUserEditData = {
      'tabName': 'nationalIdentifiers',
      'delId': identityItem?.id,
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

  commonBottomSheet({edit = false,identityId}){

    editAbout(){
      if(_identityFormKey.currentState!.validate()){
        var jsonUserEditData = {
          'country': selectedCountry,
          'idType': selectedType,
          'idNumber': idNumberController.text,
          'issueDate': issueDateController.text,
          'expiryDate': expireDateController.text,
          'tabName': 'nationalIdentifiers',
          'editId': identityId.id
        };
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

    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: StatefulBuilder(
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
                          child: const Icon(Icons.close, size: 35, color: Colors.white,)),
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
                              const SizedBox(height: 20,),
                              Text("Add National Identifiers", style: setTextStyle(20, FontWeight.w600)),
                              Padding(
                                padding: const EdgeInsets.only(top:20,bottom: 25),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      decoration: containerBorder(),
                                      child: Padding(padding: const EdgeInsets.all(5),
                                        child: DropdownButton2<String>(
                                          underline: Container(),
                                          isExpanded: true,
                                          hint: const Text('----'),
                                          value: selectedCountry,
                                          onChanged: (String? value) {
                                            setState(() {
                                              selectedCountry = value!;
                                              selectedType = getIDTypes()[0];
                                            });
                                            // getIDTypes();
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
                                          items: countryDetailsModels.nationalIdentifiers!.map((e) =>
                                          DropdownMenuItem<String>(
                                            value: e.sId!,
                                            child: Text(
                                              e.sId!, style: setTextStyle(14, FontWeight.w500),
                                            ),
                                          )).toList(),
                                        ),
                                      ),
                                    ),
                                    textFieldTitle(title:'Country')
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 25),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                        decoration: containerBorder(),
                                        child: Padding(
                                          padding: const EdgeInsets.all(5),
                                          child:
                                          DropdownButton2(
                                            underline: Container(),
                                            isExpanded: true,
                                            hint: const Text('----'),
                                            value: selectedType,
                                            onChanged: (value) {
                                              if (value!=null){
                                                setState(() {
                                                  selectedType = value;
                                                  //  print('selected @@@${selectedType?[1]}');
                                                });
                                              }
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
                                            items: getIDTypes().map((id) =>
                                                DropdownMenuItem(
                                                  value: id,
                                                  child: Text(
                                                    id, style: setTextStyle(14, FontWeight.w500),
                                                  ),
                                                )).toList(),
                                          ),
                                        )
                                    ),
                                    textFieldTitle(title:'Id Type')
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 25),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      decoration: containerBorder(),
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
                                    textFieldTitle(title:'Id Number')
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 25),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      decoration: containerBorder(),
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
                                            debugPrint("Date is not selected");
                                          }
                                        },
                                      ),
                                    ),
                                    textFieldTitle(title:'Issue Date')
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 25),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      decoration: containerBorder(),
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
                                              lastDate: DateTime(2030));

                                          if (pickedDate != null) {
                                            String formattedDate =
                                            DateFormat('dd-MMM-yyyy').format(pickedDate);
                                            setState(() {
                                              expireDateController.text = formattedDate; //set output date to TextField value.
                                            });
                                          } else {
                                            debugPrint("Date is not selected");
                                          }
                                        },
                                      ),
                                    ),
                                    textFieldTitle(title:'Expiry Date')
                                  ],
                                ),
                              ),
                              Align(alignment: Alignment.center,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                                  child: yellowRoundedButton(edit==false ? saveAbout : editAbout, 'Save'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
        )
    );
  }

  List<String> getIDTypes(){
    List<String> ids = <String> [];
    for (var country in countryDetailsModels.nationalIdentifiers!){
      if (country.sId == selectedCountry){
        ids = List.generate(country.docs!.length, (index) => country.docs![index].idType!);
      }
    }
    return ids;
  }

  saveAbout(){
    if(_identityFormKey.currentState!.validate()){
      var jsonUserEditData = {
        'country': selectedCountry,
        'idType': selectedType,
        'idNumber': idNumberController.text,
        'issueDate': issueDateController.text,
        'expiryDate': expireDateController.text,
        'tabName': 'nationalIdentifiers',
      };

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

