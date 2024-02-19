import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SkillsProfile extends StatefulWidget {
  EmployeeDetailsModels?  employeeDetailsModels;
  SkillsProfile({
    super.key,
    this.employeeDetailsModels,
  });

  @override
  State<SkillsProfile> createState() => _SkillsProfileState();
}

class _SkillsProfileState extends State<SkillsProfile> {

  final _aboutFormKey = GlobalKey<FormState>();
  late TextEditingController descriptionController;

  late EmployeeDetailsModels  employeeData;

  List skillList = [
    {
      'name': 'JacobJonesdfsfsfdsfsfdsfJacobJonesdfsfsfdsfsfdsfJacobJonesdfsfsfdsfsfdsfJacobJonesdfsfsfdsfsfdsf',
    },
    {
      'name': 'JacobJonesdfsfsfdsfsfdsfJacobJonefdsf',
    },
  ];

  @override
  void initState() {
    super.initState();
    descriptionController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
              backgroundColor: Colors.white,
              appBar: getBackButtonAppBar(context, 'Skills'),
              body: SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                      child: Consumer<UpdateProvider>(
                          builder: (context,value,child){
                            if(value.employeeDetails != null) {
                              employeeData = value.employeeDetails!;
                              return Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      descriptionController = TextEditingController();
                                      commonBottomSheet();
                                    },
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Container(
                                        padding: const EdgeInsets.only(left: 5, right: 5),
                                        width: MediaQuery.of(context).size.width * .20,
                                        decoration: containerWithBgBoader(context, fontColor: appColorYellow),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text('+', style: setTextStyle(20, FontWeight.w500),),
                                            Text('Add', style: setTextStyle(15, FontWeight.w500),)
                                          ],
                                        ),

                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 15),
                                    child: (value.employeeDetails?.staff?.skills == null || value.employeeDetails?.staff?.skills!.length == 0)
                                        ? Align(
                                        alignment: Alignment.center,
                                        child: Text('Skills Data is Empty', style: setTextStyle(13, FontWeight.w400),))
                                        : ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: employeeData.staff?.skills?.length,
                                      itemBuilder: (context, index) {
                                        final skillsItem = employeeData.staff?.skills?[index];
                                        return Padding(
                                          padding: const EdgeInsets.only(bottom: 10),
                                          child: Container(
                                            width: double.infinity,
                                            // height: 150,
                                            decoration: BoxDecoration(
                                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                                color: appColorYellow.withOpacity(.30)
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(12),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 5,
                                                    child: Text('${skillsItem?.skillText}', style: setTextStyle(13, FontWeight.w500),),
                                                  ),
                                                  const SizedBox(width: 15,),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Row(
                                                      children: [
                                                        InkWell(
                                                            onTap: (){
                                                              descriptionController = TextEditingController(text:skillsItem?.skillText);
                                                              descriptionController = TextEditingController(text:skillsItem?.skillText);
                                                              commonBottomSheet(edit: true, aboutId: skillsItem);
                                                            },
                                                            child: Image.asset('assets/profileIcons/edit.png')),
                                                        const SizedBox(width: 10,),
                                                        InkWell(
                                                            onTap: (){
                                                              deleteIdentity(skillsItem);
                                                            },
                                                            child: Image.asset('assets/profileIcons/delete.png', color: appColorBlack, height: 15,)),
                                                      ],
                                                    ),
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
                              );
                            }
                            return Center(child: CircularProgressIndicator(color: appColorYellow,),);
                          }
                      ),
                    ),
                  )),
            );
  }

  commonBottomSheet({edit = false,aboutId}){

    editAbout(){
      if(_aboutFormKey.currentState!.validate()){
        var jsonUserEditData = {
          'skillText': descriptionController.text,
          'tabName': 'skills',
          'editId': aboutId.id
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
        builder: (context) =>
            StatefulBuilder(
                builder: (context, setState) {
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
                            child: const Icon(
                              Icons.close, size: 35,
                              color: Colors.white,)),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20),),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          child: Form(
                            key: _aboutFormKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 20,),
                                Text("About Me", style: setTextStyle(20, FontWeight.w600)),
                                Padding(
                                  padding: const EdgeInsets.only(top: 15, bottom: 15),
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Container(
                                        height: 130,
                                        decoration: containerBoader(),
                                        child: TextFormField(
                                          controller: descriptionController,
                                          cursorColor: Colors.black,
                                          maxLines: 5,
                                          style: setTextStyle(14, FontWeight.w500),
                                          decoration: editInputDecoration,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return 'Please enter descriptions';
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      textFieldTitle(
                                          title: 'Description')
                                    ],
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.center,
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
                })
    );
  }
  deleteIdentity(aboutDelItem){
    var jsonUserEditData = {
      'tabName': 'skills',
      'delId': aboutDelItem?.id,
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

  saveAbout(){
    if(_aboutFormKey.currentState!.validate()){
      var jsonUserEditData = {
        'skillText': descriptionController.text,
        'tabName': 'skills',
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