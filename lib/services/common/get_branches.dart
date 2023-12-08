import 'package:flutter/cupertino.dart';

import '../../models/branchModels/branch.dart';
import '../../utility/constants.dart';
import '../api/api_calls.dart';
import '../api/api_path.dart';

getBranches(context) async {
  APICalls apiCalls =
      APICalls(path: '${APIPath.getBranches}${Constants.userIdValue}');
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('categories: ${response}');
  List<Branch> allBranches = [];
  for (int i = 0; i < response['branches'].length; i++) {
    allBranches.add(Branch.fromJson(response['branches'][i]));
  }
  return allBranches;
}
