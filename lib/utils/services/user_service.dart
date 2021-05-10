import 'dart:convert';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  Future<Profile> getUser({bool force = false}) async {
    if (force) return _fetchAndSave();

    final prefs = await SharedPreferences.getInstance();
    var cachedUser = prefs.getString(AppConstants.userInfo);

    if (cachedUser == null) return _fetchAndSave();

    Profile profile = Profile.fromMap(json.decode(cachedUser));

    if (profile.isExpired) {
      return _fetchAndSave();
    } else
      return profile;
  }

  Future deleteUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.userInfo);
  }

  Future<Profile> _fetchAndSave() async {
    var profile = await new RestApiService().getProfile();
    if (profile != null) {
      profile.expireDate = DateTime.now().add(Duration(days: 1));
      _save(profile);
    }
    return profile;
  }

  _save(Profile profile) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonObj = profile.toJson();
    final info = jsonEncode(jsonObj);
    prefs.setString(AppConstants.userInfo, info);
  }
}
