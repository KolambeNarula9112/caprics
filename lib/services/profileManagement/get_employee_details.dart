import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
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