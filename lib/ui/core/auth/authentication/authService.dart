import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final FlutterAppAuth appAuth = FlutterAppAuth();
  Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  /// -----------------------------------
  ///           Auth0 Variables
  /// -----------------------------------
  static const AUTH0_DOMAIN = 'mobilityintel.us.auth0.com';
  static const AUTH0_CLIENT_ID = 'p9HZG9CLQ9MkSr10zxllDcaE3cH46qbN';

  static const AUTH0_REDIRECT_URI = 'com.mobilityintel.app://login-callback';
  static const AUTH0_ISSUER = 'https://$AUTH0_DOMAIN';

  Map<String, dynamic> parseIdToken(String idToken) {
    final parts = idToken.split(r'.');
    assert(parts.length == 3);

    return jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))));
  }

  Future<Map<String, dynamic>> getUserDetails(String accessToken) async {
    final url = 'https://$AUTH0_DOMAIN/userinfo';
    final response = await http.get(
      url,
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
    // setState(() {
    //   isBusy = true;
    //   errorMessage = '';
    // });

    try {
      final AuthorizationTokenResponse result =
          await appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(AUTH0_CLIENT_ID, AUTH0_REDIRECT_URI,
            issuer: 'https://$AUTH0_DOMAIN',
            scopes: [
              'openid',
              'profile',
              'offline_access'
            ],
            promptValues: [
              'login'
            ] // ignore any existing session; force interactive login prompt
            ),
      );
      final idToken = parseIdToken(result.idToken);
      final profile = await getUserDetails(result.accessToken);
      log('loginAction: $idToken');
      setToken(result);
      // await secureStorage.write(
      //     key: 'refresh_token', value: result.refreshToken);
      // setState(() {
      //   isBusy = false;
      //   isLoggedIn = true;
      //   name = idToken['name'];
      //   picture = profile['picture'];
      // });
    } catch (e, s) {
      print('login error: $e - stack: $s');

      // setState(() {
      //   isBusy = false;
      //   isLoggedIn = false;
      //   errorMessage = e.toString();
      // });
    }
  }

  void logoutAction() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove('refresh_token');
    await prefs.remove('token');
    // setState(() {
    //   isLoggedIn = false;
    //   isBusy = false;
    // });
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
    final storedRefreshToken = prefs.getString('refresh_token');
    return storedRefreshToken;
  }

  Future<void> setToken(TokenResponse token) async {
    final SharedPreferences prefs = await _prefs;
    if (token.refreshToken != null) {
      await prefs.setString('refresh_token', token.refreshToken);
    }
    await prefs.setString('token', token.accessToken);
  }

  Future<void> initAction() async {
    final storedRefreshToken = await getRefreshToken();
    if (storedRefreshToken == null) {
      log('No refresh token found');
      loginAction();
      return;
    }

    // // setState(() {
    // //   isBusy = true;
    // // });
    // log('token found');

    try {
      final response = await appAuth.token(TokenRequest(
        AUTH0_CLIENT_ID,
        AUTH0_REDIRECT_URI,
        issuer: AUTH0_ISSUER,
        refreshToken: storedRefreshToken,
      ));

      final idToken = parseIdToken(response.idToken);
      final profile = await getUserDetails(response.accessToken);
      log('user info is: $profile');

      await setToken(response);

      // setState(() {
      //   isBusy = false;
      //   isLoggedIn = true;
      //   name = idToken['name'];
      //   picture = profile['picture'];
      // });
    } catch (e, s) {
      log('error on refresh token: $e - stack: $s');
      // logoutAction();
    }
  }
}
