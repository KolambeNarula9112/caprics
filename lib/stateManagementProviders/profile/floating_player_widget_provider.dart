import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:flutter/material.dart';

class FloatingPlayerWidgetProvider extends ChangeNotifier{
  bool bottomPlayerVisibilityStatus = false;
  bool get getBottomPlayerVisibilityStatus => bottomPlayerVisibilityStatus;
  double heightOfBottomSheet = 0;
  Duration watchedDuration = Duration();
  double get getHeightOfBottomSheet => heightOfBottomSheet;
  List<DashboardContentModel> contentQueue = [];
  List<DashboardContentModel> get contentQueueGetter => contentQueue;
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

  addContentInQueue(DashboardContentModel content) {
    if(!contentQueue.contains(content)) {
      contentQueue.add(content);
    }
    debugPrint('update queue: $contentQueue');
    notifyListeners();
  }

  removeItemFromContentQueue() {
    contentQueue.removeAt(0);
    notifyListeners();
  }

  flushQueue(stat) {
    if(stat){
      contentQueue = [];
      debugPrint('flush queue: $contentQueue');
      notifyListeners();
    }
  }

}