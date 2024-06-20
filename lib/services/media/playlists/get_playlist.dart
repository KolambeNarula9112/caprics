import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

Future<PlayListModels> getPlayList() async {
  APICalls apiCalls = APICalls(path: APIPath.getPlayList,body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  PlayListModels playListModels = PlayListModels.fromJson(response);
  playListModels.playlist?.removeWhere((element) => (element.contents ?? []).isEmpty);
  return playListModels;
}

