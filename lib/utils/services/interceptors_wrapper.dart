import 'dart:developer';

import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/authService.dart';
import 'package:dio/dio.dart';

class AppInterceptors extends InterceptorsWrapper {
  @override
  Future onRequest(RequestOptions options) async {
    print(options.baseUrl + options.path);
    AuthService auth = new AuthService();
    var accessToken = await auth.getToken();
    if (accessToken == null) {
      log('trying to send request withour token exist');
      return super.onRequest(options);
    }
    options.headers["Authorization"] = "Bearer " + accessToken.toString();
    return super.onRequest(options);
  }

  @override
  Future onResponse(Response response) {
    //print(response);
    return super.onResponse(response);
  }

  @override
  Future onError(DioError err) {
    var url = err.request.uri;
    print(err);
    return super.onError(err);
  }
}
