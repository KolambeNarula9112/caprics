
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/models/mediaModels/thumbnailAndDocumentModel.dart';

class RecentViewedContentModel {
  String? sId;
  String? userId;
  DashboardContentModel? contentId;
  String? startDateTime;
  String? endDate;
  int? lastPositionInSec;

  RecentViewedContentModel({
    this.sId,
    this.userId,
    this.contentId,
    this.startDateTime,
    this.endDate,
    this.lastPositionInSec,
  });

  RecentViewedContentModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    contentId = json['contentId'] != null
        ? DashboardContentModel.fromJson(json['contentId'])
        : null;
    startDateTime = json['startDateTime'];
    endDate = json['endDate'];
    lastPositionInSec = json['lastPositionInSec'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    if (contentId != null) {
      data['contentId'] = contentId!.toJson();
    }
    data['startDateTime'] = startDateTime;
    data['endDate'] = endDate;
    data['lastPositionInSec'] = lastPositionInSec;
    return data;
  }
}

