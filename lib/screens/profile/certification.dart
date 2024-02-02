import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class Certification extends StatefulWidget {
  const Certification({super.key});

  @override
  State<Certification> createState() => _CertificationState();
}

class _CertificationState extends State<Certification> {
  List certificateList = [
    {
      'certificate_name': 'Certificate Name',
      'image': 'assets/images/course.png'
    },
    {
      'certificate_name': 'Certificate Name',
      'image': 'assets/images/course.png'
    },
  ];
  final _certificateFormKey = GlobalKey<FormState>();
  late TextEditingController certificateNameController,organizationController,yearController,certificateUrlController;

  @override
  void initState() {
    super.initState();
    certificateNameController = TextEditingController();
    organizationController = TextEditingController();
    yearController = TextEditingController();
    certificateUrlController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Certification'),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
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
                                          key: _certificateFormKey,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const SizedBox(height: 20,),
                                              Text("Add Certificate", style: setTextStyle(20, FontWeight.w600)),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 25),
                                                child: Stack(
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Container(
                                                      decoration: containerBoader(),
                                                      child: TextFormField(
                                                        controller: certificateNameController,
                                                        cursorColor: Colors.black,
                                                        style: setTextStyle(14, FontWeight.w500),
                                                        decoration: editInputDecoration,
                                                        validator: (value) {
                                                          if (value!.isEmpty) {
                                                            return 'Please enter Certificate Name';
                                                          }
                                                          return null;
                                                        },
                                                      ),
                                                    ),
                                                    textFieldTitle(title:'Certificate Name')
                                                  ],
                                                ),
                                              ),
                                              Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Container(
                                                    decoration: containerBoader(),
                                                    child: TextFormField(
                                                      controller: organizationController,
                                                      cursorColor: Colors.black,
                                                      style: setTextStyle(14, FontWeight.w500),
                                                      decoration: editInputDecoration,
                                                      validator: (value) {
                                                        if (value!.isEmpty) {
                                                          return 'Please enter Organization';
                                                        }
                                                        return null;
                                                      },
                                                    ),
                                                  ),
                                                  textFieldTitle(title:'Organization')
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
                                                        controller: yearController,
                                                        cursorColor: Colors.black,
                                                        style: setTextStyle(14, FontWeight.w500),
                                                        decoration: editInputDecoration,
                                                        validator: (value) {
                                                          if (value!.isEmpty) {
                                                            return 'Please enter Year';
                                                          }
                                                          return null;
                                                        },
                                                      ),
                                                    ),
                                                    textFieldTitle(title:'Year')
                                                  ],
                                                ),
                                              ),
                                              Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Container(
                                                    decoration: containerBoader(),
                                                    child: TextFormField(
                                                      controller: certificateUrlController,
                                                      cursorColor: Colors.black,
                                                      style: setTextStyle(14, FontWeight.w500),
                                                      decoration: editInputDecoration,
                                                      validator: (value) {
                                                        if (value!.isEmpty) {
                                                          return 'Please enter Certificate Url';
                                                        }
                                                        return null;
                                                      },
                                                    ),
                                                  ),
                                                  textFieldTitle(title:'Certificate Url')
                                                ],
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 25),
                                                child: Stack(
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Container(
                                                      width: double.infinity,
                                                      decoration: containerBoader(),
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(vertical: 15),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Image.asset('assets/profileIcons/upload.png',height: 25,color: Colors.grey,),
                                                            SizedBox(width: 5,),
                                                            Text('Upload',style: setTextStyle(12, FontWeight.w500),),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    textFieldTitle(title:'Upload')
                                                  ],
                                                ),
                                              ),

                                              Align(alignment: Alignment.center,
                                                child: Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                                                  child: yellowRoundedButton(addFuntion, 'Add'),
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
                      alignment: Alignment.center,
                      child: Container(
                        padding: const EdgeInsets.only(left: 5,right: 5,top: 8,bottom: 8),
                        width: MediaQuery.of(context).size.width*.45,
                        decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('+',style: setTextStyle(20, FontWeight.w500),),
                            Text(' Add New',style: setTextStyle(15, FontWeight.w600),)
                          ],
                        ),

                      ),
                    ),
                  ),
                  const SizedBox(height: 20,),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: certificateList.length,
                    itemBuilder: (context, index) {
                      final identificationsItem = certificateList[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          width: double.infinity,
                          decoration: containerBoader(),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                                      color: appColorBlack.withOpacity(.50)
                                  ),
                                  child: Image.asset(identificationsItem['image'],height: 45,),
                                ),
                                const SizedBox(width: 10,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(identificationsItem['certificate_name'],style: setTextStyle(12, FontWeight.w600),),
                                    Text('Organization ,2023',style: setTextStyle(9, FontWeight.w400),),
                                    const SizedBox(height: 15,),
                                    Container(
                                      padding: const EdgeInsets.only(left: 16,right: 16,top: 3,bottom: 3),
                                      decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                                      child: Text('View',style: setTextStyle(12, FontWeight.w500),),

                                    ),

                                  ],
                                )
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
          )
      ),
    );
  }
  addFuntion() {

  }

}
