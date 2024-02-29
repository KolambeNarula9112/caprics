import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/services/media/playlists/get_playlist.dart';
import 'package:flutter/material.dart';

class GetAllPlaylistProvider extends ChangeNotifier {
  PlayListModels? playListModels;
  PlayListModels? get playListGetter => playListModels;

  getPlaylists() {
    getPlayList().then((value) {
      playListModels = value;
      notifyListeners();
    });
  }
}