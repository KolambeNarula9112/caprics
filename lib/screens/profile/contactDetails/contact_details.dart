import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/profile/contactDetails/edit_contact_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class ContactDetails extends StatefulWidget {
  const ContactDetails({super.key});

  @override
  State<ContactDetails> createState() => _ContactDetailsState();
}

class _ContactDetailsState extends State<ContactDetails> {

  personalDetailEdit(){
    nextScreen(context, const EditContactDetails());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Contact Details', edit: true, editFunction:personalDetailEdit ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.mail),
                    const SizedBox(width: 15,),
                    Text('abc@gmail.com',style: setTextStyle(15, FontWeight.w400),)
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      const Icon(Icons.call),
                      const SizedBox(width: 15,),
                      Text('+91123456789',style: setTextStyle(15, FontWeight.w400),)
                    ],
                  ),
                ),
                Row(
                  children: [
                    Image.asset('assets/profileIcons/telephone.png',height: 22,),
                    const SizedBox(width: 15,),
                    Text('abc@gmail.com',style: setTextStyle(15, FontWeight.w400),)
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 15,bottom: 25),
                  child: Divider(color: Colors.grey, thickness: 1, height: 2,),
                ),
                Text('Address',style: setTextStyle(18, FontWeight.w600),),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    // width: double.infinity,
                    decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(Radius.circular(10)),
                        color:appColorYellow.withOpacity(.30)
                  ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width*.3,
                          decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8,bottom: 8,right: 10,left: 10),
                            child: Text('Permanent Address ',style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                          ),
                        ),
                         const SizedBox(height: 10,),
                         Text('E1,First Floor ,Sector 3, Noida Uttar Pradesh,201301'
                             '',style: setTextStyle(15, FontWeight.w500),)
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      color:appColorYellow.withOpacity(.30)
                ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8,bottom: 8,right: 10,left: 10),
                          child: Text('correspondence Address ',style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                        ),
                      ),
                       const SizedBox(height: 10,),
                       Text('E1,First Floor ,Sector 3, Noida Uttar Pradesh,201301'
                           '',style: setTextStyle(15, FontWeight.w500),)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
