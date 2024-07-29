import 'dart:developer';
import 'package:flutter/material.dart';

import '../../models/gradeModels/grade.dart';
import '../../services/api/api_calls.dart';
import '../../services/api/api_path.dart';
import '../../utility/constants.dart';

class MonitorProgressProvider extends ChangeNotifier{

  void nl() => notifyListeners();

  void reset(){
    _currentBranch = _currentGrade = _currentSection = _currentSubject = null;
    _grades = null;
    _gradesError = null;
    notifyListeners();
  }

  String? _currentBranch;
  String? get currentBranch => _currentBranch;
  void setCurrentBranch(String? cb) => _currentBranch = cb;

  String? _currentGrade;
  String? get currentGrade => _currentGrade;
  void setCurrentGrade(String? cc) => _currentGrade = cc;

  String? _currentSection;
  String? get currentSection => _currentSection;
  void setCurrentSection(String? cs) => _currentGrade = cs;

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

  List<GradeModel>? _grades;
  List<GradeModel>? get grades => _grades;
  setGrades(List<GradeModel>? s){
    _grades = s;
    notifyListeners();
  }

  String? _gradesError;
  String? get gradesError => _gradesError;
  setGradesError(String? e){
    _gradesError = e;
    notifyListeners();
  }

  void fetchGrades() async {
    APICalls apiCalls = APICalls(path: '${APIPath.getGrades}/${Constants.userIdValue}');
    try{
      await apiCalls.getData(withHeader: true).then((response) {
        List<GradeModel> gradesList =
        List.from(response['grades']).map((e) => GradeModel.fromJson(e)).toList();
        setGrades(gradesList);
        _toViewBranch = {};
        for (GradeModel grade in grades!) {
          _toViewBranch[grade.gradeId] = true;
        }
      });
    } catch(e){
      setGradesError(e.toString());
    }
  }

  String? _courseProgressError;
  String? get courseProgressError => _courseProgressError;
  setCourseProgressError(String? e){
    _courseProgressError = e;
    notifyListeners();
  }

  //todo
  void fetchCourseProgress(String classId, String sectionId) async {
    APICalls apiCalls = APICalls(path: '${APIPath.getGrades}/${Constants.userIdValue}');
    try{
      await apiCalls.getData(withHeader: true).then((response) {
        List<GradeModel> gradesList =
        List.from(response['grades']).map((e) => GradeModel.fromJson(e)).toList();
        setGrades(gradesList);
      });
    } catch(e){
      setCourseProgressError(e.toString());
    }
  }

}