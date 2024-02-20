import 'dart:convert' as convert;
import 'dart:io';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class APICalls {
  final String path;
  final Map<String, dynamic>? body;
  File? file;

  late final http.Response? response;
  late final http.StreamedResponse? streamedResponse;

  APICalls({required this.path, this.body, this.file});

  Future<dynamic> getData({bool withHeader = false}) async {
    debugPrint(Constants.accessTokenValue);
    try {
      if (withHeader) {
        response = await http.get(
          Uri.parse(Constants.capricsBaseAPI + path),
          headers: {
            'Authorization': 'Bearer ${Constants.accessTokenValue}',
            'Content-Type': 'application/json',
          },
        );
      } else {
        response = await http.get(Uri.parse(Constants.capricsBaseAPI + path),
            headers: {'Content-Type': 'application/json'});
      }
      return convert.jsonDecode((response!.body));
    } catch (e) {
      debugPrint(
          '========\nGET REQUEST ERROR: URL: ${Constants.capricsBaseAPI}$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<dynamic> postData({bool withHeader = false}) async {
    // try {
    if (withHeader) {
      response = await http.post(
        Uri.parse(Constants.capricsBaseAPI + path),
        body: convert.jsonEncode(body),
        headers: {
          'Authorization': 'Bearer ${Constants.accessTokenValue}',
          'Content-Type': 'application/json'
        },
      );
    } else {
      response = await http.post(Uri.parse(Constants.capricsBaseAPI + path),
          body: convert.jsonEncode(body),
          headers: {'Content-Type': 'application/json'});
    }
    return convert.jsonDecode((response?.body)!);
  }

  Future multipartPostData(
      {bool withHeader = false, required Map<String, String> multipartBody}) async {
    var request = http.MultipartRequest(
        'POST', Uri.parse(Constants.capricsBaseAPI + path));

    request.files.add(http.MultipartFile(
      'file',
      file!.readAsBytes().asStream(),
      file!.lengthSync(),
      filename: file!.path,
      contentType: MediaType('image', 'jpeg'),
    ));

    request.fields.addAll(multipartBody);
    if (withHeader) {
      Map<String, String> headers = {
        "Authorization": "Bearer ${Constants.accessTokenValue}",
        "Content-type": "multipart/form-data"
      };
      request.headers.addAll(headers);
    }
    streamedResponse = await request.send();
    response = await http.Response.fromStream(streamedResponse!);
    // debugPrint('### ${response!.body}');
    return convert.jsonDecode((response!.body));
  }

  Future multipartPatchData(
      {bool withHeader = false, required Map<String, String> multipartBody}) async {
    var request = http.MultipartRequest(
        'PATCH', Uri.parse(Constants.capricsBaseAPI + path));
    request.fields.addAll(multipartBody);
    if(file != null) {
      request.files.add(http.MultipartFile(
        'file',
        file!.readAsBytes().asStream(),
        file!.lengthSync(),
        filename: file!.path,
        contentType: MediaType('image', 'jpeg'),
      ));
    }
    if (withHeader) {
      Map<String, String> headers = {
        "Authorization": "Bearer ${Constants.accessTokenValue}",
        "Content-type": "multipart/form-data"
      };
      request.headers.addAll(headers);
    }
    streamedResponse = await request.send();
    response = await http.Response.fromStream(streamedResponse!);
    // debugPrint('### ${response!.body}');
    return convert.jsonDecode((response!.body));
  }

  Future<Map<String, dynamic>?> deleteData({bool withHeader = true}) async {
    try {
      response = await http.delete(Uri.parse(Constants.capricsBaseAPI + path),
          body: convert.jsonEncode(body),
          headers: withHeader
              ? {
                  'Authorization': 'Bearer ${Constants.accessTokenValue}',
                  'Content-Type': 'application/json'
                }
              : {'Content-Type': 'application/json'});

      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      // debugPrint(e);
      // debugPrint('========\nDELETE REQUEST ERROR: URL: ${Constants.capricsBaseAPI}$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String, dynamic>?>? putData({bool withHeader = true}) async {
    try {
      if (withHeader) {
        debugPrint(
            'before request ${Constants.accessTokenValue} ${convert.jsonEncode(body)}');
        response = await http.put(
          Uri.parse(Constants.capricsBaseAPI + path),
          headers: {
            'Authorization': 'Bearer ${Constants.accessTokenValue}',
            'Content-Type': 'application/json'
          },
          body: convert.jsonEncode(body),
        );
        debugPrint('after request');
      } else {
        response = await http.put(Uri.parse(Constants.capricsBaseAPI + path),
            body: convert.jsonEncode(body),
            headers: {'Content-Type': 'application/json'});
      }

      debugPrint('response status: ${response!.statusCode} ${response!.body}');
      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      debugPrint(
          '========\nPUT REQUEST ERROR: URL: ${Constants.capricsBaseAPI}$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String, dynamic>?>? patchData({bool withHeader = true}) async {
    try {
      if (withHeader) {
        debugPrint(
            'before request ${Constants.accessTokenValue} ${convert.jsonEncode(body)}');
        response = await http.patch(
          Uri.parse(Constants.capricsBaseAPI + path),
          headers: {
            'Authorization': 'Bearer ${Constants.accessTokenValue}',
            'Content-Type': 'application/json'
          },
          body: convert.jsonEncode(body),
        );
        debugPrint('after request');
      } else {
        response = await http.patch(Uri.parse(Constants.capricsBaseAPI + path),
            body: convert.jsonEncode(body),
            headers: {'Content-Type': 'application/json'});
      }

      debugPrint('response status: ${response!.statusCode} ${response!.body}');
      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      debugPrint(
          '========\nPUT REQUEST ERROR: URL: ${Constants.capricsBaseAPI}$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }
}
