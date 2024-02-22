import 'package:caprics/models/profileManagementsModels/address_type_details_models.dart';
import 'package:caprics/models/profileManagementsModels/blood_details_models.dart';
import 'package:caprics/models/profileManagementsModels/country_details_models.dart';
import 'package:caprics/models/profileManagementsModels/degree_details_models.dart';
import 'package:caprics/models/profileManagementsModels/emergency_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_types_models.dart';
import 'package:caprics/models/profileManagementsModels/gender_details_models.dart';
import 'package:caprics/models/profileManagementsModels/marital_details_models.dart';
import 'package:caprics/models/profileManagementsModels/nationality_details_models.dart';
import 'package:caprics/models/profileManagementsModels/relatationship_details_models.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<EmployeeDetailsModels> getEmployeeDetails(String userId) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getEmployeeDetails}/$userId', body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  EmployeeDetailsModels employeeDetails = EmployeeDetailsModels.fromJson(response);
  return employeeDetails;
}

Future<GenderDetailsModels> getGenderDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getGenderDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  GenderDetailsModels genderDetails = GenderDetailsModels.fromJson(response);
  return genderDetails;
}

Future<BloodGroupDetailsModels> getBloodGroupDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getBloodDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  BloodGroupDetailsModels bloodGroupsDetails = BloodGroupDetailsModels.fromJson(response);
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

Future<SalutationsDetailsModels> getSalutationsDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getSalutationsDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  SalutationsDetailsModels emergencyContactsDetailsModels = SalutationsDetailsModels.fromJson(response);
  return emergencyContactsDetailsModels;
}

Future<RelationShipsDetailsModels> getRelationsDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getRelationsDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  RelationShipsDetailsModels relationShipsDetailsModels = RelationShipsDetailsModels.fromJson(response);
  return relationShipsDetailsModels;
}

Future<DegreeDetailsModels> getDegreeDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getDegreeDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  DegreeDetailsModels degreeDetailsModels = DegreeDetailsModels.fromJson(response);
  return degreeDetailsModels;
}

Future<EmployeeTypeModels> getEmployeeTypeDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getEmployeeTypeDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  EmployeeTypeModels employeeTypeModels = EmployeeTypeModels.fromJson(response);
  return employeeTypeModels;
}

Future<AddressTypeDetailsModels> getAddressTypeDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getAddressTypeDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  AddressTypeDetailsModels addressTypeDetailsModels = AddressTypeDetailsModels.fromJson(response);
  return addressTypeDetailsModels;
}

Future<CountryDetailsModels> getCountryDetails() async {
  APICalls apiCalls = APICalls(path: APIPath.getCountryDetails, body: {});
  dynamic response = await apiCalls.getData(withHeader: true,);
  CountryDetailsModels countryDetails = CountryDetailsModels.fromJson(response);
  // print('response@@ ${response}');
  return countryDetails;
}

