import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/screens/profile/personalDetails/base_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'emergency_contact.dart';
import 'national_identifications.dart';

class EditPersonalDetails extends StatefulWidget {
  final EmployeeDetailsModels  employeeDetailsModels;
  const EditPersonalDetails({
    required this.employeeDetailsModels,
    super.key
  });

  @override
  State<EditPersonalDetails> createState() => _EditPersonalDetailsState();
}

class _EditPersonalDetailsState extends State<EditPersonalDetails> with TickerProviderStateMixin {
  late TabController tabController;

  late EmployeeDetailsModels  employeeData;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(
      length: 3,
      vsync: this,
    );
    employeeData = widget.employeeDetailsModels;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Personal Details'),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: appColorYellow.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: TabBar(
                  // tabAlignment: TabAlignment.center,
                    controller: tabController,
                    // isScrollable: true,
                    splashFactory: NoSplash.splashFactory,
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.transparent,
                    indicatorWeight: 0.1,
                    padding: const EdgeInsets.all(5),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 0),
                    labelColor: Colors.black,
                    labelStyle: setTextStyle(12, FontWeight.w600),
                    unselectedLabelStyle: setTextStyle(12, FontWeight.w400),
                    indicatorSize: TabBarIndicatorSize.label,
                    indicator: BoxDecoration(
                        color: appColorYellow,
                        borderRadius: BorderRadius.circular(100)),
                    onTap: (index) {
                      setState(() {});
                    },
                    tabs: const [
                      Tab(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          child: Text('Basic Details', textAlign: TextAlign.center,),
                        ),
                      ),
                      Tab(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          child: Text('National Identification', textAlign: TextAlign.center,),
                        ),
                      ),
                      Tab(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          child: Text('Emergency Contact', textAlign: TextAlign.center,),
                        ),
                      ),
                    ]),
              ),
            ),
            Flexible(
              child: TabBarView(
                controller: tabController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  BasicDetails(employeeDetailsModels: employeeData),
                  NationalIdentifications(employeeDetailsModels: employeeData),
                  EmergencyContact(employeeDetailsModels: employeeData)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
