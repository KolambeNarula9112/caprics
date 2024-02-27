import 'package:caprics/models/branchModels/branch.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<List<Branch>> getBranches() async {
  APICalls apiCalls =
      APICalls(path: '${APIPath.getBranches}/${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('branches: $response');
  List<Branch> allBranches = [];
  for (int i = 0; i < response['branches'].length; i++) {
    if(response['branches'][i] != null) {
      allBranches.add(Branch.fromJson(response['branches'][i]));
    }
  }
  return allBranches;
}
