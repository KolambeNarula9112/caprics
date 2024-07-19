import 'package:caprics/models/branchModels/branch.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';

Future<List<Branch>> getBranches(context) async {
  APICalls apiCalls =
      APICalls(path: '${APIPath.getBranches}/${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('branches: $response');
  List<Branch> allBranches = [];
  try{
    for (int i = 0; i < response['branches'].length; i++) {
      if(response['branches'][i] != null) {
        allBranches.add(Branch.fromJson(response['branches'][i]));
      }
    }
  } catch (e) {
    if(response['message'] == 'Access Token Expired'){
      Constants.signOut(context);
      showSnackbar(context, 'Please login again');
    }

    throw Exception(e);
    // return [];
  }

  return allBranches;
}
