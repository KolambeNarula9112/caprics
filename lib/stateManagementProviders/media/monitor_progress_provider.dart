import 'dart:developer';

import 'package:caprics/main.dart';
import 'package:caprics/models/courseProgress/course_progress_model2.dart';
import 'package:flutter/material.dart';

import '../../models/branchModels/branch.dart';
import '../../models/courseProgress/pre_primary_course_progress.dart';
import '../../models/gradeModels/grade.dart';
import '../../services/api/api_calls.dart';
import '../../services/api/api_path.dart';
import '../../utility/constants.dart';

class MonitorProgressProvider extends ChangeNotifier{

  void nl() => notifyListeners();

  void reset(){
    _currentBranchId = _currentClassId = _currentSectionId = _currentSubjectId = null;
    _grades = null;
    _gradesError = null;
    notifyListeners();
  }

  String? _currentBranchId;
  String? get currentBranchId => _currentBranchId;
  void setCurrentBranchId(String? cb) => _currentBranchId = cb;

  String? _currentClassId;
  String? get currentClassId => _currentClassId;
  void setCurrentClassId(String? cc) => _currentClassId = cc;

  String? _currentSectionId;
  String? get currentSectionId => _currentSectionId;
  void setCurrentSectionId(String? cs) => _currentSectionId = cs;

  String? _currentSubjectId;
  String? get currentSubjectId => _currentSubjectId;
  void setCurrentSubject(String? cs) {
    _currentSubjectId = cs;
  }

  bool _isPrimary = true;
  bool get isPrimary => _isPrimary;
  void setIsPrimary(bool b){
    _isPrimary = b;
    notifyListeners();
  }

  List<GradeModel>? _grades;
  List<GradeModel>? get grades => _grades;
  setGrades(List<GradeModel>? s){
    _grades = s;
  }

  String? _gradesError;
  String? get gradesError => _gradesError;
  setGradesError(String? e){
    _gradesError = e;
    notifyListeners();
  }

  String? _branchError;
  String? get branchError => _branchError;
  setBranchError(String? e){
    _branchError = e;
    notifyListeners();
  }
  
  List<Branch>? _branches;
  List<Branch>? get branches => _branches;
  setBranches(List<Branch>? b){
    _branches = b;
    notifyListeners();
  }

  List<String> _selectedBranches = <String>[];
  List<String> get selectedBranches => _selectedBranches;
  void setSelectedBranches(List<String> b){
    _selectedBranches = b;
    notifyListeners();
  }
  removeFromSelectedBranches(String id){
    if(_selectedBranches.any((branch) => branch == id)){
      _selectedBranches.remove(id);
      notifyListeners();
    }
  }
  addToSelectedBranches(String id){
    if(!_selectedBranches.any((branch) => branch == id)){
      _selectedBranches.add(id);
      notifyListeners();
    }
  }

  Branch? getBranch(String branchId){
    if (
    branches != null &&
        branches!.isNotEmpty &&
        branches!.any((branch) => branch.id == branchId)
    ){
      return branches!.firstWhere((branch) => branch.id == branchId);
    }
    return null;
  }

  void fetchBranches() async{
    APICalls apiCalls = APICalls(path: '${APIPath.getBranches}/${Constants.userIdValue}');
    // try{
      print(Constants.userIdValue);
      await apiCalls.getData(withHeader: true).then((response) {
        List<Branch> allBranches = <Branch>[];
        final res = response as Map<String,dynamic>;
        if (res.containsKey('branches')){
          for (Map<String,dynamic> branch in res['branches']){
            allBranches.add(Branch.fromJson(branch));
          }
          setBranches(allBranches);
          log(branches!.length.toString(), name: 'fetchBranches()');
          setSelectedBranches(List.generate(branches!.length, (index) => branches![index].id),);
          if (branches != null && branches!.length == 1){
            setCurrentBranchId(branches!.first.id);
            log(currentBranchId!, name: 'currentBranch');
            if (classes != null && classes!.isNotEmpty){
              filterClassesForCurrentBranch();
              log(classesForCurrentBranch.length.toString(), name: 'classesForCurrentBranch');
            }
          }
        } else if (res.containsKey('message') && res['message'] == 'Access Token Expired'){
          Constants.signOut(navKey.currentContext!);
        } else {
          setBranchError('Something Went Wrong');
        }
      });
    // } catch(e){
    //   setBranchError(e.toString());
    // }
  }

  List<GradeClassModel>? _classes;
  List<GradeClassModel>? get classes => _classes;
  void clearClasses(){
    if (_classes != null){
      _classes!.clear();
    }
  }
  void addClass({required String id, required String branch, required String name}){
    _classes ??= <GradeClassModel>[];
    if (! _classes!.any((clas) => clas.id == id)){
      _classes!.add(GradeClassModel(id: id, name: name, branch: branch, sections: <String>[]));
    }
  }
  void setClasses(List<GradeClassModel>? c) => _classes = c;
  void addSectionToClass(String id, String sectionId){
    for (int i = 0 ; i < classes!.length; i++){
      if(classes![i].id == id){
        if (!classes![i].sections.contains(sectionId)){
          _classes![i].sections.add(sectionId);
        }        
        break;
      }
    }
  }
  GradeClassModel? get currentClass {
    if (
    classes != null
    && classes!.isNotEmpty
    && currentClassId != null
    && classes!.any((clas) => clas.id == currentClassId)
    ){
      return classes!.firstWhere((clas) => clas.id == currentClassId);
    }
    return null;
  }

  void fetchGrades() async {
    APICalls apiCalls = APICalls(path: '${APIPath.getGrades}/${Constants.userIdValue}');
    try{
      await apiCalls.getData(withHeader: true).then((response) {
        List<GradeModel> gradesList =
        List.from(response['grades']).map((e) => GradeModel.fromJson(e)).toList();
        setGrades(gradesList);
        if (grades != null){
          clearClasses();
          // List<GradeClassModel> cls = <GradeClassModel>[];
          for(GradeModel grade in grades!){
            // TODO:
            addClass(id: grade.gradeId,name: grade.gradeName, branch: grade.branchId);
            addSectionToClass(grade.gradeId, grade.id);
          }
          if(currentBranchId != null){
            filterClassesForCurrentBranch();
          }
        }
      });
    } catch(e){
      setGradesError(e.toString());
    }
  }

  // List<GradeModel> _gradesForCurrentBranch = <GradeModel>[];
  // List<GradeModel> get gradesForCurrentBranch => _gradesForCurrentBranch;

  List<GradeClassModel> _classesForCurrentBranch = <GradeClassModel>[];
  List<GradeClassModel> get classesForCurrentBranch => _classesForCurrentBranch;
  setClassesForCurrentBranch(List<GradeClassModel> gcm){
    _classesForCurrentBranch = gcm;
  }

  void filterClassesForCurrentBranch(){
    log('filter classes for branch $currentBranchId', name: 'FILTER');
    if (classes!.any((clas) => clas.branch == currentBranchId)){
      setClassesForCurrentBranch(classes!.where((clas) => clas.branch == currentBranchId ).toList());
      if (classesForCurrentBranch.length == 1){
        setCurrentClassId(classesForCurrentBranch.first.id);
      }
    } else {
      setClassesForCurrentBranch(<GradeClassModel>[]);
    }
  }

  GradeModel? getSection(String sectionId){
    if (
    grades != null &&
        grades!.isNotEmpty &&
        grades!.any((grade) => grade.id == sectionId)
    ){
      // debugPrint('list of sec ${((grades ?? []).where((element) => element.gradeId == sectionId)).toList().length}');
      return grades!.firstWhere((grade) => grade.id == sectionId);
    }
    return null;
  }

  String? _courseProgressError;
  String? get courseProgressError => _courseProgressError;
  setCourseProgressError(String? e){
    _courseProgressError = e;
    notifyListeners();
  }

  List<PrimaryCourseProgressModel>? _courseProgress;
  List<PrimaryCourseProgressModel>? get courseProgress => _courseProgress;
  void setCourseProgress(List<PrimaryCourseProgressModel>? cpm){
    _courseProgress = cpm;
    notifyListeners();
  }
  //todo
  void fetchPrimaryCourseProgress(String branchId, String sectionId) async {
    APICalls apiCalls = APICalls(path: '${APIPath.primaryProgress}$branchId/$sectionId');
    try{
      await apiCalls.getData(withHeader: true).then((response) {
        log(response.toString(), name: 'PrimaryCourseProgress RESPONSE');
        if(response.containsKey('courseProgress') && response['courseProgress'] is List){
          final cp = response['courseProgress'].map((e) => PrimaryCourseProgressModel.fromJSON(e)).toList().cast<PrimaryCourseProgressModel>();
          setCourseProgress(cp);
          log('${courseProgress == null}', name: 'fetchPrimaryCourseProgress()' );
        }
      });
    } catch(e){
      setCourseProgressError(e.toString());
    }
  }

  String? _PPError;
  String? get PPError => _PPError;
  setPPError(String? e){
    _PPError = e;
    notifyListeners();
  }

  List<PPCourseProgress>? _ppCourseProgress;
  List<PPCourseProgress>? get ppCourseProgress => _ppCourseProgress;
  setPPCourseProgress(List<PPCourseProgress>? ppcp){
    _ppCourseProgress = ppcp;
    notifyListeners();
  }

  void fetchPrePrimaryCourseProgress(String branchId, String sectionId) async {
    APICalls apiCalls = APICalls(path: '${APIPath.prePrimaryProgress}$branchId/$sectionId');
    try{
      await apiCalls.getData(withHeader: true).then((response) {
        log(response.toString(), name: 'PrePrimaryCourseProgress RESPONSE');
        if(response.containsKey('data') && response['data'] is List){
          final cp = response['data'].map((e) => PPCourseProgress.fromJSON(e)).toList().cast<PPCourseProgress>();
          setPPCourseProgress(cp);
          log('${courseProgress == null}', name: 'fetchPrePrimaryCourseProgress()' );
        }
      });
    } catch(e){
      setPPError(e.toString());
    }
  }
}

//represents Class(grade) only ||| Branch > Class/Grade > Section > Course/Subject > Topic > Subtopic
class GradeClassModel{
  final String id;
  final String branch;
  final String name;
  final List<String> sections;

  GradeClassModel({required this.id, required this.branch, required this.name, required this.sections,});
}