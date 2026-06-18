import 'dart:io';

import 'package:file_picker/file_picker.dart';

Future<File?> pickAudio() async {
  try {
    final result = await FilePicker.pickFiles(type: FileType.audio);

    if (result != null) {
      return File(result.files.first.path!);
    }

    return null;
  } catch (e) {
    return null;
  }
}

Future<File?> pickImage() async {
  try {
    final result = await FilePicker.pickFiles(type: FileType.image);

    if (result != null) {
      return File(result.files.first.path!);
    }

    return null;
  } catch (e) {
    return null;
  }
}
