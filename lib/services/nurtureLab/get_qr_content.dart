import 'dart:collection';

import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';

Future getQRContent(context, qrCodeId) async{
  APICalls apiCalls = APICalls(path: '${APIPath.getQrContent}/$qrCodeId');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response of get qr content: $response');
  if(response["status"]== "success") {

    final SplayTreeMap<int, dynamic> orderedContentMap = SplayTreeMap<int, dynamic>();
    if(response['qrStatus'] != 'Active') {
      showSnackbar(context, 'This QR is currently inactive!', duration: 2);
      popScreen(context);
    } else {
      for(int i=0; i<response["data"].length; i++) {
        orderedContentMap[response["data"][i]['priorityOrder']] = response["data"][i];
      }
    }
    // debugPrint('response of get qr content in ordered manner: $orderedContentMap');
    return orderedContentMap;
  } else {
    return 'error';
  }
}