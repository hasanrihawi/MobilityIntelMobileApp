import 'package:firebase_storage/firebase_storage.dart';

class Firebaseservice {
  static List<String> urls = <String>[];

  Future<List<String>> getHeaderImagesUrls() async {
    if (urls.length > 0) return urls;
    ListResult result =
        await FirebaseStorage.instance.ref().child('Upload-Photos').listAll();

    for (var file in result.items) {
      final String url = await file.getDownloadURL();
      urls.add(url);
    }
    return urls;
  }
}
