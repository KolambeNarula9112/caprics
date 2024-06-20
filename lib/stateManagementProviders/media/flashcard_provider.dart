import 'package:caprics/models/flashcard_models.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:flutter/material.dart';

class FlashcardProvider extends ChangeNotifier{

  List<FlashcardCategoryModel>? _flashcardCategories;
  List<FlashcardCategoryModel>? get flashcardCategories => _flashcardCategories;
  void setFlashcardCategory(List<FlashcardCategoryModel>? fcm){
    _flashcardCategories = fcm;
    notifyListeners();
  }

  bool _isCurrentFlashcardFlipped = false;  //true for front, false for back
  bool get isCurrentFlashcardFlipped => _isCurrentFlashcardFlipped;
  void flipCurrentFlashcard(bool? b){
    _isCurrentFlashcardFlipped = b ?? !_isCurrentFlashcardFlipped;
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
      debugPrint('>>>>>>>>>>>>> ${res.runtimeType} ${res['status']} ${res['message']}');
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
      debugPrint('>>>>>>>>>>>>> ${res.runtimeType} ${res['status']} ${res['message']}');
      // debugPrint(res.toString());
      if (res != null && res is Map<String,dynamic>){
        if (res.containsKey('status') && res['status'] == 'success' && res.containsKey('flashCardSet') && res['flashCardSet'].isNotEmpty){
          List<FlashcardSetModel> fsmList = <FlashcardSetModel>[];
          for (Map<String,dynamic> fs in res['flashCardSet']){
            FlashcardSetModel fsm = FlashcardSetModel.fromJSON(fs);
            fsmList.add(fsm);
          }
          setFlashcardSets(fsmList);
        } else{
          if (res.containsKey('message')){
            setFlashcardSetError(res['message']);
          }
        }
      }
    }).onError((error, stackTrace) {
      setFlashcardSetError(error.toString());
    }).timeout(const Duration(seconds: 10), onTimeout: (){
      setFlashcardCategoryError('Connection Timed Out!!!');
    });
  }

  List<FlashcardSetModel> fsetForCat(String categoryId){
    if(flashcardCategories != null && flashcardCategories!.isEmpty && flashcardSets != null && flashcardSets!.isEmpty){
      return <FlashcardSetModel>[];
    }
    return flashcardSets!.where((fs) => fs.categoryId.id == categoryId).toList();
  }

}