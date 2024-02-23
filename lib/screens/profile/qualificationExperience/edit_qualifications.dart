import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/screens/profile/qualificationExperience/add_qualifications.dart';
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
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'add_experience.dart';

class EditQualification extends StatefulWidget {
  final EmployeeDetailsModels  employeeDetailsModels;
  const EditQualification({
    required this.employeeDetailsModels,
    super.key
  });

  @override
  State<EditQualification> createState() => _EditQualificationState();
}

class _EditQualificationState extends State<EditQualification> {

  List qualificationList = [
    {
      'universityName': 'National Institute of Technology',
      'courseName': 'B.S.C, Computer Science ',
      'year': '2016-2019',
      'grade': '8',
    },
  ];
  List experienceList = [
    {
      'name': 'Lorem Ipsum',
      'employmentName': 'Deep',
      'experience': '20-6-20 - Present, 1 year',
      'city': 'Noida',
    },
    {
      'name': 'Lorem Ipsum',
      'employmentName': 'Deep',
      'experience': '20-6-20 - Present, 1 year',
      'city': 'Noida',
    },
  ];
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController expController;

  late EmployeeDetailsModels  data;

  @override
  void initState() {
    super.initState();
    data = widget.employeeDetailsModels;
    expController = TextEditingController(text:'${widget.employeeDetailsModels.staff?.yearsOfExperience}');
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UpdateProvider>(
        builder: (context,value,child){
         return Scaffold(
          backgroundColor: Colors.white,
          appBar: getBackButtonAppBar(context, 'Qualification & Experience',),
          body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(top:10,bottom: 70,left: 20,right: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 25),
                        child: Form(
                          key: _editFormKey,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child: TextFormField(
                                  controller: expController,
                                  cursorColor: Colors.black,
                                  keyboardType: TextInputType.number,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Total Years of Experience';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              textFieldTitle(title:'Total Years of Experience')
                            ],
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Qualification',style: setTextStyle(17, FontWeight.w600),),
                          InkWell(
                            onTap: (){
                              nextScreen(context, AddQualifications());
                            },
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
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child:(value.employeeDetails?.staff?.qualification == null || value.employeeDetails?.staff?.qualification!.length == 0)
                            ? Align(
                            alignment: Alignment.center,
                            child: Text('Qualification Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                            : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: value.employeeDetails?.staff?.qualification?.length,
                          itemBuilder: (context, index){
                            final qualificationsItem = value.employeeDetails?.staff?.qualification?[index];
                            return  Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child:  Container(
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
                                        Text('${qualificationsItem?.school}',style: setTextStyle(12, FontWeight.w600),),
                                        const Spacer(),
                                        InkWell(
                                            onTap: (){
                                              nextScreen(context, AddQualifications(qualificationDetails: qualificationsItem, edit: true));
                                            },
                                            child: Image.asset('assets/profileIcons/edit.png')),
                                        const SizedBox(width: 15,),
                                        InkWell(
                                            onTap: (){
                                              deleteQualificationsData(qualificationsItem);
                                            },
                                            child: Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,)),
                                      ],
                                    ),
                                    Text('${qualificationsItem?.degree?.code}',style: setTextStyle(12, FontWeight.w400),),
                                    (qualificationsItem?.startDate != null && qualificationsItem?.endDate != null)
                                        ?  Text(
                                      '${DateFormat('yyyy').format(DateTime.parse(DateFormat('yyyy-MM-dd').format(DateTime.parse('${qualificationsItem?.startDate}'))))}'
                                          '- ${DateFormat('yyyy').format(DateTime.parse('${qualificationsItem?.endDate}'))}',
                                      style: setTextStyle(12, FontWeight.w400),)
                                        : const Text('null') ,
                                    Text('${qualificationsItem?.score}',style: setTextStyle(12, FontWeight.w400),),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Experience',style: setTextStyle(17, FontWeight.w600),),
                          InkWell(
                            onTap: (){
                              nextScreen(context, AddExperience());
                            },
                            child: addButtonWithCenterRight(context)
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: (value.employeeDetails?.staff?.experience == null || value.employeeDetails?.staff?.experience!.length == 0)
                            ? Align(
                            alignment: Alignment.center,
                            child: Text('Experience Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                            : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: value.employeeDetails?.staff?.experience!.length,
                        itemBuilder: (context, index){
                          final experienceListItem = value.employeeDetails?.staff?.experience![index];
                          return  Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child:  Container(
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
                                      Text('${experienceListItem?.title}',style: setTextStyle(12, FontWeight.w600),),
                                      const Spacer(),
                                      InkWell(
                                          onTap: (){
                                            nextScreen(context, AddExperience(experienceDetails: experienceListItem,edit: true,));
                                          },
                                          child: Image.asset('assets/profileIcons/edit.png')),
                                      const SizedBox(width: 15,),
                                      InkWell(
                                          onTap: ()
                                          {
                                            deleteExperienceData(experienceListItem);
                                          },
                                          child: Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,)),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text('Employment Name-',style: setTextStyle(12, FontWeight.w500),),
                                      Text('${experienceListItem?.employerName}',style: setTextStyle(12, FontWeight.w400),),
                                    ],
                                  ),
                                  experienceListItem?.startDate != null && experienceListItem?.endDate != null ?
                                  Text(
                                    '${DateFormat('yyyy').format(DateTime.parse('${experienceListItem?.startDate}'))}'
                                        '- ${DateFormat('yyyy').format(DateTime.parse('${experienceListItem?.endDate}'))}',
                                    style: setTextStyle(12, FontWeight.w400),) : const Text(''),
                                  Text('${experienceListItem?.location}',style: setTextStyle(12, FontWeight.w400),),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                      ),
                    ],
                  ),
                ),
              )
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Padding(
            padding: const EdgeInsets.only(top:20,bottom: 20,left: 40,right: 40),
            child:  yellowRoundedButton(saveData, 'Save'),
          ),
    );
        });
  }
  saveData() {
    if(_editFormKey.currentState!.validate()){
      var jsonUserEditData = {
        'yearsOfExperience': expController.text,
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
  deleteQualificationsData(qualificationsItem){
    var jsonUserEditData = {
      'tabName': 'qualification',
      'delId': qualificationsItem?.id,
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
  deleteExperienceData(experienceItem){
    var jsonUserEditData = {
      'tabName': 'experience',
      'delId': experienceItem?.id,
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
