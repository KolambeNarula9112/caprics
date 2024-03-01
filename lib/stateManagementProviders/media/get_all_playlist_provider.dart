import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/services/media/playlists/get_playlist.dart';
import 'package:flutter/material.dart';

class GetAllPlaylistProvider extends ChangeNotifier {
  PlayListModels? playListModels;
  List<Map<Playlist, bool>>? playListsWithCheck;
  PlayListModels? get playListGetter => playListModels;
  List<Map<Playlist, bool>>? get playListsWithCheckGetter => playListsWithCheck;

  getPlaylists() {
    getPlayList().then((value) async{
      playListModels = value;
      await playlistsWithCheck();
      notifyListeners();
    });
  }

  playlistsWithCheck() async {
    playListsWithCheck = [];
    for(var playlist in (playListModels?.playlist ?? [])) {
      playListsWithCheck?.add({playlist: false});
    }
    return playListsWithCheck;
  }
}