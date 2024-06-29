import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';
import 'dart:developer';

class FlashcardProvider extends ChangeNotifier{

  void nl() => notifyListeners();

  List<FlashcardCategoryModel>? _flashcardCategories;
  List<FlashcardCategoryModel>? get flashcardCategories => _flashcardCategories;
  void setFlashcardCategory(List<FlashcardCategoryModel>? fcm){
    _flashcardCategories = fcm;
    notifyListeners();
  }


  FlashcardModel? _flashcard; //current flashcard on screen
  FlashcardModel? get flashcard => _flashcard;
  void setFlashcard(FlashcardModel? fm){
    _flashcard = fm;
    notifyListeners();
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

  fetchFlashcardCategories()async{
    APICalls apiCalls = APICalls(path: APIPath.getFlashcardCategory);
    setFlashcardCategoryError(null);
    await apiCalls.getData(withHeader: true).then((res) {
      // debugPrint('>>>>>>>>>>>>> ${res.runtimeType} ${res['status']} ${res['message']}');
      // debugPrint(res.toString());
      if (res != null && res is Map<String,dynamic>){
        if (res.containsKey('status') && res['status'] == 'success' && res.containsKey('flash') && res['flash'].isNotEmpty){
          List<FlashcardCategoryModel> fcmList = <FlashcardCategoryModel>[];
          for (Map<String,dynamic> fc in res['flash']){
            FlashcardCategoryModel fcm = FlashcardCategoryModel.fromJSON(fc);
            fcmList.add(fcm);
          }
          setFlashcardCategory(fcmList);
        } else{
          if (res.containsKey('message')){
            setFlashcardCategoryError(res['message']);
          }
        }
      }
    }).onError((error, stackTrace) {
      setFlashcardCategoryError(error.toString());
    }).timeout(const Duration(seconds: 10), onTimeout: (){
      setFlashcardCategoryError('Connection Timed Out!!!');
    });
  }

  List<FlashcardSetModel>? _flashcardSets;
  List<FlashcardSetModel>? get flashcardSets => _flashcardSets;
  void setFlashcardSets(List<FlashcardSetModel>? fsm){
    _flashcardSets = fsm;
    notifyListeners();
  }

  fetchFlashcardSets() async{
    APICalls apiCalls = APICalls(path: APIPath.getFlashcardSets);
    setFlashcardSetError(null);
    await apiCalls.getData(withHeader: true).then((res) {
      // debugPrint('>>>>>>>>>>>>> ${res.runtimeType} ${res['status']} ${res['message']}');
      // log(res.toString(), name: 'fetchFlashcardSets() RESPONSE');
      if (res != null && res is Map<String,dynamic>){
        if (res.containsKey('status') && res['status'] == 'success' && res.containsKey('flashCardSet') && res['flashCardSet'].isNotEmpty){
          List<FlashcardSetModel> fsmList = <FlashcardSetModel>[];
          for (Map<String,dynamic> fs in res['flashCardSet']){
            // log('> CREATING MODEL FOR ${fs['_id']}');
            // log(fs.toString(), name: 'Flashcardset response');
            // if(fs['_id'] == '6673ca5c2d19db13ad29c5bd'){
            //   log(fs['flashcards'].length.toString(), name: 'FlashCard set with flashcard');
            // } else {
            //   log(fs['_id'], name: 'Flashcard set id not matching');
            // }
            FlashcardSetModel fsm = FlashcardSetModel.fromJSON(fs);
            fsmList.add(fsm);
            // if(fs['_id'] == '6673ca5c2d19db13ad29c5bd') {
            //   log('Flashcards length: ${fsm.flashcards.length}', name: fsm.id);
            // }
          }
          setFlashcardSets(fsmList);
          for(FlashcardSetModel f in flashcardSets!){
            log('${f.title} ${f.flashcards.length}', name: f.id);
          }
        } else{
          if (res.containsKey('message')){
            setFlashcardSetError(res['message']);
          }
        }
      }
    }).onError((error, stackTrace) {
      // log(stackTrace.toString(), name : 'FLASHCARD SET ERROR STACKTRACE');
      setFlashcardSetError(error.toString());
    }).timeout(const Duration(seconds: 10), onTimeout: (){
      setFlashcardCategoryError('Connection Timed Out!!!');
    });
  }

  List<FlashcardSetModel> fsetForCat(String categoryId){
    if(flashcardSets != null && flashcardSets!.any((element) => element.categoryId.id == categoryId)){
      return flashcardSets!.where((fs) {
        return fs.categoryId.id == categoryId;
      }).toList();
    }
    return <FlashcardSetModel>[];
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