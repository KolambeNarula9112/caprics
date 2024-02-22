import 'package:flutter/material.dart';

class UpdateSaveListProvider with ChangeNotifier{
 List<Map<String,dynamic>> videoPlayList = [{ 'title': 'Playlist 1','value': false}];
 //[{'Playlist 1': false}];
  //[
    // ['Playlist 1', false],
    // ['Playlist 2', false],
    // ['Playlist 3', false],
    // ['Playlist 4', false],
  //];
  setVideoPlaylist(Map<String,dynamic> playlist){
    videoPlayList.add(playlist);
    notifyListeners();
  }
}