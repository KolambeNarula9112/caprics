import 'dart:developer';
import 'package:flutter/material.dart';

class MonitorProgressProvider extends ChangeNotifier{

  void nl() => notifyListeners();

  void reset(){
    _currentBranch = _currentClass = _currentSection = _currentSubject = null;
    notifyListeners();
  }

  String? _currentBranch;
  String? get currentBranch => _currentBranch;
  void setCurrentBranch(String? cb) => _currentBranch = cb;

  String? _currentClass;
  String? get currentClass => _currentClass;
  void setCurrentClass(String? cc) => _currentBranch = cc;

  String? _currentSection;
  String? get currentSection => _currentSection;
  void setCurrentSection(String? cs) => _currentBranch = cs;

  String? _currentSubject;
  String? get currentSubject => _currentSubject;
  void setCurrentSubject(String? cs) {
    _currentSubject = cs;
    notifyListeners();
  }

  //TODO : init with branch_id as key and true as value for all branches
  Map<String, bool> _toViewBranch = <String,bool>{};
  Map<String, bool> get toViewBranch => _toViewBranch;
  void toggleBranchSelection(String branchId, [bool? b]){
    if(_toViewBranch.containsKey(branchId)){
      _toViewBranch[branchId] = b??!_toViewBranch[branchId]!;
    } else {
      log('Branch Id $branchId not found', name: 'toggleBranchSelection() Error');
    }
  }

  bool _isPrimary = true;
  bool get isPrimary => _isPrimary;
  void setIsPrimary(bool b){
    _isPrimary = b;
    notifyListeners();
  }

  List<String> get selectedBranches {
    return toViewBranch.keys.toList().where((branch) => toViewBranch[branch]! ).toList();
  }
}