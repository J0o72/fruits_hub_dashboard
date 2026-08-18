import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:fruit_dashboard/core/services/storage_service.dart';
import 'package:path/path.dart';

class FirebaseStoragee implements StoarageService {
  final stoargeReference = FirebaseStorage.instance.ref();
  @override
  Future<String> uploadFile(File file, String path) async {
    String filename = basename(file.path);
    String fileExtension = extension(file.path);

    var fileRef = stoargeReference.child('$path/$filename/.$fileExtension');

    await fileRef.putFile(file);
    var fileUrl = fileRef.getDownloadURL();

    return fileUrl;
  }
}
