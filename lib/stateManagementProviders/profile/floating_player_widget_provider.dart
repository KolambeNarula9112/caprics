import 'package:flutter/material.dart';

class FloatingPlayerWidgetProvider extends ChangeNotifier{
  bool bottomPlayerVisibilityStatus = false;
  bool get getBottomPlayerVisibilityStatus => bottomPlayerVisibilityStatus;
  double heightOfBottomSheet = 0;
  Duration watchedDuration = Duration();
  double get getHeightOfBottomSheet => heightOfBottomSheet;
  List<String> videoQueueUrls = [];
  List<String> get videoQueueGetter => videoQueueUrls;
  Duration get watchedDurationGetter => watchedDuration;

  setWatchedDuration(Duration duration) {
    watchedDuration = duration;
    notifyListeners();
  }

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