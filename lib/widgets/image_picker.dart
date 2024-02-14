
// ImageUpload
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as Path;

// String? base64Image;
// String proofTitle = 'Upload your Certificate';
// File? image;
// List imageFileList = [];
Future pickImage({source, setState,base64Image,file,proofTitle}) async {
  try {
    var image1 = await ImagePicker().pickImage(source: source);
    if(image1 == null) return;
    final imageTemp = File(image1.path);
    List<int> imageBytes = imageTemp.readAsBytesSync();
    base64Image = base64Encode(imageBytes);
    List? path;

    setState(() {
      file = imageTemp;
      path = file!.path.split('/');
      proofTitle = path![path!.length-1].toString();
     // imageFileList.add(File(file!.path));
    });
  } on PlatformException catch(e) {
    debugPrint('Failed to pick image: $e');
  }
}