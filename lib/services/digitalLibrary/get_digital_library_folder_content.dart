import 'package:caprics/models/digitalLibraryModels/digital_library_folder_content.dart';
import 'package:caprics/services/api/api_calls.dart';
import 'package:caprics/services/api/api_path.dart';

Future<DigitalLibraryFolderContentModel> getDigitalLibraryFolderContent({folderId}) async {
  APICalls apiCalls = APICalls(path: '${APIPath.getDigitalLibraryContentByFolderId}$folderId', body: {});
  dynamic response = await apiCalls.getData(withHeader: true);
  DigitalLibraryFolderContentModel digitalLibraryFolderContent = DigitalLibraryFolderContentModel.fromJson(response);

  return digitalLibraryFolderContent;
}