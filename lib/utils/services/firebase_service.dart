import 'package:firebase_storage/firebase_storage.dart';

class Firebaseservice {
  Future<void> getHeaderImagesUrls() async {
    ListResult result =
        await FirebaseStorage.instance.ref().child('Upload-Photos').listAll();

    result.items.forEach((Reference ref) {
      print('Found file: $ref');
    });

    result.prefixes.forEach((Reference ref) {
      print('Found directory: $ref');
    });
  }
}
