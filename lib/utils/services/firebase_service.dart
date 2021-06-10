import 'dart:io';

import 'package:MobilityIntelMobileApp/models/userDeviceInfoForAdd.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/authService.dart';
import 'package:MobilityIntelMobileApp/utils/services/notification_api_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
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

  static void registerDeviceTokenWithFCM() async {
    await Firebase.initializeApp();
    var token = await FirebaseMessaging.instance.getToken(
        vapidKey:
            "BI2nx6yie_eSNWGKeZqg4WbiDkSv7LGFr_NfVtiXa99XnaqPbHyqdkkLbsf4sf4xohzDE4OXIHZYgDjXS83f_O0");
    AuthService auth = new AuthService();
    var t = await auth.getToken();
    var userDetailsResult = await auth.getUserDetails(t);
    String userName = userDetailsResult.entries
        .firstWhere((element) => element.key == "nickname")
        .value;
    var userReferenceId = auth
        .parseToken(t)
        .entries
        .firstWhere(
            (element) => element.key == "https://mobilityintel.com/referenceId")
        .value;
    if (userReferenceId != null)
      NotificationApiService().registerDevice(UserDeviceInfoForAdd(
          key: token,
          userName: userName,
          userId: userReferenceId,
          platform: Platform.operatingSystem));
  }
}
