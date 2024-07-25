import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';

Future<List<AssignedEbooks>> getAssignedEbooks() async {
  List<AssignedEbooks> assignedEbooks = [];
  try{
    APICalls apiCalls = APICalls(path: '${APIPath.getAssignedEbook}/${Constants.userIdValue}');
    dynamic response = await apiCalls.getData(withHeader: true);
    // debugPrint('response of get assigned ebooks: $response');

    assignedEbooks = List.from(response['assignedEbooks']).map((e) => AssignedEbooks.fromJson(e)).toList();
    // debugPrint('response of get assigned ebooks: ${assignedEbooks.length}');
  } catch (e) {
    throw Exception(e);
  }
  return assignedEbooks;
}