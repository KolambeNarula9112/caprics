import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter/material.dart';
import 'dart:developer';

import '../../models/flashcard_and_ebook_category_model.dart';

class FlashcardProvider extends ChangeNotifier{

  void nl() => notifyListeners();

  List<FlashcardAndEbookCategoryModel>? _flashcardCategories;
  // List<FlashcardAndEbookCategoryModel>? get flashcardCategories => _flashcardCategories;
  void _setFlashcardCategory(List<FlashcardAndEbookCategoryModel>? fcm){
    _flashcardCategories = fcm;
    // notifyListeners();
  }

  String? _flashcardCategoryError;
  String? get flashcardCategoryError => _flashcardCategoryError;
  bool get hasFlashcardCategoryError => _flashcardCategoryError != null;
  void setFlashcardCategoryError(String? e) {
    _flashcardCategoryError = e;
    notifyListeners();
  }

  String? _flashcardSetError;
  String? get flashcardSetError => _flashcardSetError;
  bool get hasFlashcardSetError => _flashcardSetError != null;
  void setFlashcardSetError(String? e) {
    _flashcardSetError = e;
    notifyListeners();
  }

  String? _flashcardDataError;
  String? get flashcardDataError => _flashcardDataError;
  bool get hasFlashcardDataError => _flashcardDataError != null;
  void setFlashcardDataError(String? e) {
    _flashcardDataError = e;
    notifyListeners();
  }

  List<FlashcardSetModel>? _flashcardSets;
  void _setFlashcardSets(List<FlashcardSetModel>? fsm){
    _flashcardSets = fsm;
    // notifyListeners();
  }

  // fetchFlashcardCategories()async{
  //   APICalls apiCalls = APICalls(path: APIPath.getFlashcardCategory);
  //   setFlashcardCategoryError(null);
  //   await apiCalls.getData(withHeader: true).then((res) {
  //     // debugPrint('>>>>>>>>>>>>> ${res.runtimeType} ${res['status']} ${res['message']}');
  //     // debugPrint(res.toString());
  //     if (res != null && res is Map<String,dynamic>){
  //       if (res.containsKey('status') && res['status'] == 'success' && res.containsKey('flash') && res['flash'].isNotEmpty){
  //         List<FlashcardCategoryModel> fcmList = <FlashcardCategoryModel>[];
  //         for (Map<String,dynamic> fc in res['flash']){
  //           FlashcardCategoryModel fcm = FlashcardCategoryModel.fromJSON(fc);
  //           fcmList.add(fcm);
  //         }
  //         setFlashcardCategory(fcmList);
  //       } else{
  //         if (res.containsKey('message')){
  //           setFlashcardCategoryError(res['message']);
  //         }
  //       }
  //     }
  //   }).onError((error, stackTrace) {
  //     setFlashcardCategoryError(error.toString());
  //   }).timeout(const Duration(seconds: 10), onTimeout: (){
  //     setFlashcardCategoryError('Connection Timed Out!!!');
  //   });
  // }

  // fetchFlashcardSets() async{
  //   APICalls apiCalls = APICalls(path: APIPath.getFlashcardSets);
  //   setFlashcardSetError(null);
  //   await apiCalls.getData(withHeader: true).then((res) {
  //     // debugPrint('>>>>>>>>>>>>> ${res.runtimeType} ${res['status']} ${res['message']}');
  //     // log(res.toString(), name: 'fetchFlashcardSets() RESPONSE');
  //     if (res != null && res is Map<String,dynamic>){
  //       if (res.containsKey('status') && res['status'] == 'success' && res.containsKey('flashCardSet') && res['flashCardSet'].isNotEmpty){
  //         List<FlashcardSetModel> fsmList = <FlashcardSetModel>[];
  //         for (Map<String,dynamic> fs in res['flashCardSet']){
  //           // log('> CREATING MODEL FOR ${fs['_id']}');
  //           // log(fs.toString(), name: 'Flashcardset response');
  //           // if(fs['_id'] == '6673ca5c2d19db13ad29c5bd'){
  //           //   log(fs['flashcards'].length.toString(), name: 'FlashCard set with flashcard');
  //           // } else {
  //           //   log(fs['_id'], name: 'Flashcard set id not matching');
  //           // }
  //           FlashcardSetModel fsm = FlashcardSetModel.fromJSON(fs);
  //           fsmList.add(fsm);
  //           // if(fs['_id'] == '6673ca5c2d19db13ad29c5bd') {
  //           //   log('Flashcards length: ${fsm.flashcards.length}', name: fsm.id);
  //           // }
  //         }
  //         setFlashcardSets(fsmList);
  //         for(FlashcardSetModel f in flashcardSets!){
  //           log('${f.title} ${f.flashcards.length}', name: f.id);
  //         }
  //       } else{
  //         if (res.containsKey('message')){
  //           setFlashcardSetError(res['message']);
  //         }
  //       }
  //     }
  //   }).onError((error, stackTrace) {
  //     // log(stackTrace.toString(), name : 'FLASHCARD SET ERROR STACKTRACE');
  //     setFlashcardSetError(error.toString());
  //   }).timeout(const Duration(seconds: 10), onTimeout: (){
  //     setFlashcardSetError('Connection Timed Out!!!');
  //   });
  // }

  //>>>>>>>>>>>>>>>>>>>>>>>>>Assigned>>>>>>>>>

  Map<String, DashboardContentModel> libraryContent = {};
  Map<String, DashboardContentModel> get getLibraryContent => libraryContent;

  List<AssignedFlashcardModel>? _assignedFlashcardData;
  List<AssignedFlashcardModel>? get data => _assignedFlashcardData;
  setAssignedFlashcardData(List<AssignedFlashcardModel>? flashcardData){
    _assignedFlashcardData = flashcardData;
    // log('[${_assignedFlashcardData!.length}]' ,name: 'setAssignedFlashcardData()');
    List<FlashcardAndEbookCategoryModel> cats = <FlashcardAndEbookCategoryModel>[];
    List<FlashcardSetModel> sets = <FlashcardSetModel>[];
    Map<String, List<String>> catsetmap = <String, List<String>>{};
    if(data != null && data!.isNotEmpty){
      // log('data not null not empty' ,name: 'setAssignedFlashcardData()');
      for(int i = 0 ; i < data!.length ; i++){
        // log('data[$i] ${data![i].bundle.flashcardSets.length}' ,name: 'setAssignedFlashcardData()');
        for ( int j = 0; j < data![i].bundle.flashcardSets.length; j++){
          // log('data[$i].bundle.flashcardSets[$j]' ,name: 'setAssignedFlashcardData()');
          if(!cats.any((element) => element.id == data![i].bundle.flashcardSets[j].categoryId.id)){
            cats.add(data![i].bundle.flashcardSets[j].categoryId);
            // log('new Cat Added' ,name: 'setAssignedFlashcardData()');
            if (!catsetmap.containsKey(data![i].bundle.flashcardSets[j].categoryId.id)){
              catsetmap[data![i].bundle.flashcardSets[j].categoryId.id] = <String>[];
            }
          }
          if(!sets.any((element) => element.id == data![i].bundle.flashcardSets[j].id)){
            sets.add(data![i].bundle.flashcardSets[j]);
            // log('new set Added' ,name: 'setAssignedFlashcardData()');
            if (catsetmap.containsKey(data![i].bundle.flashcardSets[j].categoryId.id)){
              if (!catsetmap[data![i].bundle.flashcardSets[j].categoryId.id]!.contains(data![i].bundle.flashcardSets[j].id)){
                catsetmap[data![i].bundle.flashcardSets[j].categoryId.id]!.add(data![i].bundle.flashcardSets[j].id);
              }
            }
          }
        }
      }
    }

    // log(catsetmap.toString() ,name: 'setAssignedFlashcardData() before');
    // log('cats : [${cats.length}]' ,name: 'setAssignedFlashcardData() before');
    // log('sets : [${sets.length}]' ,name: 'setAssignedFlashcardData() before');

    _setFlashcardCategory(cats);
    _setFlashcardSets(sets);
    _setCatSets(catsetmap);

    // log(catSets.toString() ,name: 'setAssignedFlashcardData()');
    // log('cats : [${flashcardCategories?.length}]' ,name: 'setAssignedFlashcardData()');
    // log('sets : [${flashcardSets?.length}]' ,name: 'setAssignedFlashcardData()');

    notifyListeners();
  }

  FlashcardSetModel? getSet(String id){
    if(_flashcardSets == null ||
        _flashcardSets!.isEmpty ||
        !_flashcardSets!.any((fset) => fset.id == id)
    ){
      return null;
    }
    return _flashcardSets!.firstWhere((flashcardSet) => flashcardSet.id == id);
  }

  FlashcardAndEbookCategoryModel? getCat(String id){
    if(_flashcardCategories == null ||
        _flashcardCategories!.isEmpty ||
    !_flashcardCategories!.any((fcat) => fcat.id == id)
    ){
      return null;
    }
    return _flashcardCategories!.firstWhere((flashcardCat) => flashcardCat.id == id);
  }

  fetchAssignedFlashcardData() async {
    APICalls apiCalls = APICalls(path: APIPath.getAssignedFlashcards+Constants.userIdValue);
    setFlashcardDataError(null);
    await apiCalls.getData(withHeader: true).then((res) async {
      debugPrint('>>>>>>>>>>>>> $res');
      log(res.toString(), name: 'fetchFlashcardData() RESPONSE');
      if (res != null && res is Map<String,dynamic>){
        if (res.containsKey('assignedFlashCards') && res['assignedFlashCards'].isNotEmpty){
          List<AssignedFlashcardModel> fsmList = <AssignedFlashcardModel>[];
          for (Map<String,dynamic> fs in res['assignedFlashCards']){
            // log('> CREATING MODEL FOR ${fs['_id']}');
            // log(fs.toString(), name: 'Flashcardset response');
            // if(fs['_id'] == '6673ca5c2d19db13ad29c5bd'){
            //   log(fs['flashcards'].length.toString(), name: 'FlashCard set with flashcard');
            // } else {
            //   log(fs['_id'], name: 'Flashcard set id not matching');
            // }
            AssignedFlashcardModel fsm = AssignedFlashcardModel.fromJSON(fs);
            fsmList.add(fsm);
            for(var flashCardSet in fsm.bundle.flashcardSets) {
              for( var flashCard in flashCardSet.flashcards) {
                if(flashCard.front.contentCardId != 'NA') {
                  DashboardContentModel con = await getContent(flashCard.front.contentCardId);
                  libraryContent[flashCard.front.contentCardId] = con;
                }
              }
            }
            // if(fs['_id'] == '6673ca5c2d19db13ad29c5bd') {
            //   log('Flashcards length: ${fsm.flashcards.length}', name: fsm.id);
            // }
          }
          setAssignedFlashcardData(fsmList);
        } else{
          if (res.containsKey('message')){
            setFlashcardDataError(res['message']);
          }
        }
      }
    }).onError((error, stackTrace) {
      // log(stackTrace.toString(), name : 'FLASHCARD SET ERROR STACKTRACE');
      setFlashcardDataError(error.toString());
    }).timeout(const Duration(seconds: 10), onTimeout: (){
      setFlashcardDataError('Connection Timed Out!!!');
    });
  }

  List<FlashcardSetModel> fsetForCat(String categoryId){
    if(_flashcardSets != null && _flashcardSets!.any((element) => element.categoryId.id == categoryId)){
      return _flashcardSets!.where((fs) {
        return fs.categoryId.id == categoryId;
      }).toList();
    }
    return <FlashcardSetModel>[];
  }

  Map<String, List<String>> _assignedFlashcardCatSets = <String, List<String>>{};
  Map<String, List<String>> get catSets => _assignedFlashcardCatSets;
  void _setCatSets (Map<String, List<String>> cs){
    _assignedFlashcardCatSets = cs;
  }

  //>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  //  INDIVIDUAL FLASHCARD CONTROLS WHILE PLAYING FLASHCARDS
  //>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

  List<bool> _isFlipped = <bool>[];
  List<bool> get isFlipped => _isFlipped;
  toggleFlip([int? i]){
    if (i != null){
      if (i < isFlipped.length){
        _isFlipped[i] = !isFlipped[i];
        notifyListeners();
      }
    } else {
      if (flashcardIndex != null && flashcardIndex! < isFlipped.length){
        _isFlipped[flashcardIndex!] = !isFlipped[flashcardIndex!];
        notifyListeners();
      }
    }
    log(isFlipped.toString(), name: 'isFlipped($i) flashcardIndex:$flashcardIndex');
  }
  initFlipped(int i){
    _isFlipped = List.generate(i, (index) => false);
    notifyListeners();
  }

  int? _flashcardIndex;
  int? get flashcardIndex => _flashcardIndex;
  setFlashcardIndex (int? i){
    _flashcardIndex = i;
    notifyListeners();
  }

  bool? get isCurrentFlashcardFlipped {
    if (flashcardIndex != null && flashcardIndex != null && flashcardIndex! < isFlipped.length){
      return isFlipped[flashcardIndex!];
    }
    return null;
  }

}