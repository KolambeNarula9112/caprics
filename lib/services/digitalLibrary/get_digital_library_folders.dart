import 'package:caprics/models/digitalLibraryModels/folder_list_model.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<FolderListModels> getFolderList() async {
  APICalls apiCalls = APICalls(path: APIPath.getFolderList, body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  // debugPrint('response@@${response}');
  FolderListModels folderListModels = FolderListModels.fromJson(response);
  return folderListModels;
}