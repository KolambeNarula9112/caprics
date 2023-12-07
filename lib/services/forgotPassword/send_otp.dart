import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/widgets/snackbar.dart';

sendOTP(context, email) async{
  APICalls apiCalls = APICalls(path: '${APIPath.sendOTP}$email');
  var response = await apiCalls.getData(accessToken: 'accessToken');
  // debugPrint('response of send otp: $response');
  if(response['status'] == 'success') {
    return true;
  } else {
    showSnackbar(context, response['message']);
    return false;
  }
}