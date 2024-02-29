import 'package:caprics/models/digitalLibraryModels/preparatory_note_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<PreparatoryNotesModels> getPreparatoryNotes({folderId}) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getPreparatoryNotes}$folderId', body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
 // print('response@@${response}');
  PreparatoryNotesModels preparatoryNotesModels = PreparatoryNotesModels.fromJson(response);

  return preparatoryNotesModels;
}