import 'package:flutter/material.dart';

class FloatingPlayerWidgetProvider extends ChangeNotifier{
  bool bottomPlayerVisibilityStatus = false;
  bool get getBottomPlayerVisibilityStatus => bottomPlayerVisibilityStatus;
  double heightOfBottomSheet = 0;
  double get getHeightOfBottomSheet => heightOfBottomSheet;
  List<String> videoQueueUrls = [];
  List<String> get videoQueueGetter => videoQueueUrls;

  setBottomPlayerVisibilityStatus(bool status) {
    bottomPlayerVisibilityStatus = status;
    notifyListeners();
  }

  setHeightOfBottomSheet(double height) {
    heightOfBottomSheet = height;
    notifyListeners();
  }

  updateVideoQueue(url) {
    if(!videoQueueUrls.contains(url)) {
      videoQueueUrls.add(url);
    }
    debugPrint('update queue: $videoQueueUrls');
    notifyListeners();
  }

  flushQueue(stat) {
    if(stat){
      videoQueueUrls = [];
      debugPrint('flush queue: $videoQueueUrls');
      notifyListeners();
    }
  }

}