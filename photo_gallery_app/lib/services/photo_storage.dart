// Manages local storage of photos.
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import '../models/photo.dart';

class PhotoStorage {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<List<Photo>> getPhotos() async {
    final directoryPath = await _localPath;
    final directory = Directory(directoryPath);
    if (!await directory.exists()) {
      return [];
    }

    final files = await directory.list().toList();
    return files
        .where((file) => file is File && path.extension(file.path) == '.jpg')
        .map((file) => Photo(id: path.basenameWithoutExtension(file.path), imagePath: file.path))
        .toList();
  }

  Future<File> savePhoto(File imageFile) async {
    final directoryPath = await _localPath;
    final fileName = path.basename(imageFile.path);
    final savedImage = await imageFile.copy('$directoryPath/$fileName');
    return savedImage;
  }
}
