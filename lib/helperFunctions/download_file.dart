import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';

Future<String> getFile(url) async {
  String filePath = '';
  await FileDownloader.downloadFile(
      url: url.contains('s3')?
      url:
      Constants.capricsUploadsAPI + url,
      name: url,
      notificationType: NotificationType.disabled,
      downloadDestination: DownloadDestinations.appFiles,
      onProgress: (String? fileName, double progress) {
        debugPrint('FILE HAS PROGRESS $progress');
      },
      onDownloadCompleted: (String path) {
        debugPrint('FILE DOWNLOADED TO PATH: $path');
      },
      onDownloadError: (String error) {
        debugPrint('DOWNLOAD ERROR: $error');
      }
  ).then((value) {
    if(value != null) {
      filePath = value.path;
    }
  });

  return filePath.replaceAll('%20', ' ');
}