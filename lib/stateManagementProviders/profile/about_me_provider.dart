import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/profileManagement/get_employee_details_service.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

class UpdateProvider with ChangeNotifier {
 // String descriptions = '';
 // String get decGetter => descriptions;
  EmployeeDetailsModels? employeeDetails;
  // EmployeeDetailsModels get details => employeeDetails!;

  updateAbout(context) async{
    getEmployeeDetails(Constants.userIdValue).then((value) {
      employeeDetails = value;
      notifyListeners();
    });
  }
}


