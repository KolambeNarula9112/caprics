import 'package:caprics/models/profileManagementsModels/blood_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/models/profileManagementsModels/gender_details_models.dart';
import 'package:caprics/models/profileManagementsModels/marital_details_models.dart';
import 'package:caprics/models/profileManagementsModels/nationality_details_models.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<EmployeeDetailsModels> getEmployeeDetails(String userId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getEmployeeDetails}/$userId', body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  print('responseData@@@${response}');
  EmployeeDetailsModels employeeDetails = EmployeeDetailsModels.fromJson(response);
  // print('responsegenderSTAFF@@@${employeeDetails.staff?.gender?.code}');
  return employeeDetails;
}

Future<GenderDetailsModels> getGenderDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getGenderDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  print('responseData@@@${response}');
  GenderDetailsModels genderDetails = GenderDetailsModels.fromJson(response);
  // print('responsegenderSTAFF@@@${employeeDetails.staff?.gender?.code}');
  return genderDetails;
}

Future<BloodGroupDetailsModels> getBloodGroupDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getBloodDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
 // print('responseData@@@${response}');
  BloodGroupDetailsModels bloodGroupsDetails = BloodGroupDetailsModels.fromJson(response);
  // print('responsegenderSTAFF@@@${employeeDetails.staff?.gender?.code}');
  return bloodGroupsDetails;
}

Future<MaritalDetailsModels> getMaritalDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getMaritalDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  MaritalDetailsModels maritalGroupsDetails = MaritalDetailsModels.fromJson(response);
  return maritalGroupsDetails;
}

Future<NationalityDetailsModels> getNationalityDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getNationalityDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  NationalityDetailsModels nationalityDetails = NationalityDetailsModels.fromJson(response);
  return nationalityDetails;
}