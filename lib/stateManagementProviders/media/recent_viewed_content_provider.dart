import 'package:caprics/models/mediaModels/recent_viewed_content__models.dart';
import 'package:caprics/services/media/recentContent/get_content_view_log.dart';
import 'package:flutter/cupertino.dart';

class RecentViewedContentProvider extends ChangeNotifier {
  List<RecentViewedContentModel> recentViewedContent = [];

  getRecentViewedContent() async{
    await getRecentViewedContentLog().then((value) {
      recentViewedContent = value;
      notifyListeners();
    });
  }
}