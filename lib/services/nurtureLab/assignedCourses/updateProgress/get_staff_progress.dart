import 'package:caprics/utility/constants.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

getStaffProgress() async {
  APICalls apiCalls = APICalls(
      path: "${APIPath.getStaffProgress}?staffId=${Constants.userIdValue}",
      body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of get staff progress: $response');
  // if (response['status'] == 'success') {
  return response['data'];
  // } else {
  //   // showSnackbar(context, response['message']);
  //   return response['message'];
  // }
}
