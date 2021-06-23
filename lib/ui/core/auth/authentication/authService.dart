import 'dart:convert';
import 'dart:developer';
import 'package:MobilityIntelMobileApp/constants/auth_constants.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final FlutterAppAuth appAuth = FlutterAppAuth();
  Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  Map<String, dynamic> parseToken(String token) {
    final parts = token.split(r'.');
    assert(parts.length == 3);

    return jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))));
  }

  Future<Map<String, dynamic>> getUserDetails(String accessToken) async {
    final url = AuthConstants.userInfoUrl;
    final response = await http.get(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to get user details');
    }
  }

  Future<void> loginAction() async {
    log('try to get new token');
    try {
      final AuthorizationTokenResponse result =
          await appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
            AuthConstants.AUTH0_CLIENT_ID, AuthConstants.AUTH0_REDIRECT_URI,
            issuer: AuthConstants.AUTH0_ISSUER,
            additionalParameters: {
              'audience': 'https://mobilityintel.com'
            },
            scopes: [
              'openid',
              'profile',
              'email',
              'offline_access'
            ],
            promptValues: [
              'login'
            ] // ignore any existing session; force interactive login prompt
            ),
      );
      final token = parseToken(result.accessToken);
      // final profile = await getUserDetails(result.accessToken);
      setToken(result);
      setRefreshToken(result);
      await saveImportantInfo(result);
    } catch (e, s) {
      print('login error: $e - stack: $s');
    }
  }

  void logoutAction() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove(AuthConstants.refreshToken);
    await prefs.remove(AuthConstants.accessToken);
  }

  Future<bool> isAuthenticated() async {
    final storedRefreshToken = await getRefreshToken();
    if (storedRefreshToken == null) {
      log('No token found');
      return false;
    }
    return true;
  }

  Future<String> getRefreshToken() async {
    final SharedPreferences prefs = await _prefs;
    final storedRefreshToken = prefs.getString(AuthConstants.refreshToken);
    return storedRefreshToken;
  }

  // ignore: missing_return
  Future<void> logout() async {
    log('Logout');
    final SharedPreferences prefs = await _prefs;
    prefs.remove(AuthConstants.refreshToken);
    prefs.remove(AuthConstants.accessToken);
    prefs.remove(AuthConstants.businessName);
  }

  Future<void> setToken(TokenResponse token) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(AuthConstants.accessToken, token.accessToken);
  }

  Future<void> setRefreshToken(TokenResponse token) async {
    final SharedPreferences prefs = await _prefs;
    if (token.refreshToken != null) {
      await prefs.setString(AuthConstants.refreshToken, token.refreshToken);
    }
  }

  Future<String> getToken() async {
    final SharedPreferences prefs = await _prefs;
    return await prefs.get(AuthConstants.accessToken);
  }

  Future<String> getBusinessName() async {
    final SharedPreferences prefs = await _prefs;
    return await prefs.get(AuthConstants.businessName);
  }

  Future<void> saveImportantInfo(TokenResponse token) async {
    final SharedPreferences prefs = await _prefs;
    var accessToken = parseToken(token.accessToken);
    // final profile = await getUserDetails(token.accessToken);
    //log('user info is: $profile');
    await prefs.setString(AuthConstants.businessName,
        accessToken["https://mobilityintel.com/businessName"]);
  }

  Future<void> initAction() async {
    log('////////////////////////// init token');

    final storedRefreshToken = await getRefreshToken();
    if (storedRefreshToken == null) {
      log('No refresh token found');
      loginAction();
      return;
    }
    try {
      final response = await appAuth.token(TokenRequest(
        AuthConstants.AUTH0_CLIENT_ID,
        AuthConstants.AUTH0_REDIRECT_URI,
        issuer: AuthConstants.AUTH0_ISSUER,
        refreshToken: storedRefreshToken,
      ));

      final token = parseToken(response.accessToken);

      await setToken(response);
    } catch (e, s) {
      log('error on refresh token: $e - stack: $s');
      loginAction();
    }
  }
}
