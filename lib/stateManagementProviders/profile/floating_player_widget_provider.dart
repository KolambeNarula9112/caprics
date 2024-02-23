import 'package:flutter/cupertino.dart';

class FloatingPlayerWidgetProvider extends ChangeNotifier{
  bool bottomPlayerVisibilityStatus = false;
  bool get getBottomPlayerVisibilityStatus => bottomPlayerVisibilityStatus;
  double heightOfBottomSheet = 0;
  double get getHeightOfBottomSheet => heightOfBottomSheet;

  setBottomPlayerVisibilityStatus(bool status) {
    bottomPlayerVisibilityStatus = status;
    notifyListeners();
  }

  setHeightOfBottomSheet(double height) {
    heightOfBottomSheet = height;
    notifyListeners();
  }
}