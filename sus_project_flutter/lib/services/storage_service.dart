import 'package:image_picker/image_picker.dart';
import 'package:sus_project_client/sus_project_client.dart';

import '../client.dart';

class StorageService {
  static const maxPhotoBytes = 5 * 1024 * 1024;

  Future<String> uploadActivityPhoto(XFile file) async {
    final length = await file.length();
    if (length < 1 || length > maxPhotoBytes) {
      throw ArgumentError('Choose an image smaller than 5 MB.');
    }

    final extension = file.name.split('.').last.toLowerCase();
    final upload = await client.sustainability.createActivityPhotoUpload(
      extension,
      length,
    );
    final succeeded = await FileUploader(
      upload.uploadDescription,
    ).upload(file.openRead(), length);
    if (!succeeded) {
      throw StateError('The photo could not be uploaded.');
    }
    return upload.path;
  }
}
