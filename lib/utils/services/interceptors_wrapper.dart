import 'dart:developer';

import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/authService.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/core/register-services.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'navigation_service.dart';

class AppInterceptors extends InterceptorsWrapper {
  GlobalKey<NavigatorState> navigator;
  @override
  Future onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    print(options.baseUrl + options.path);
    AuthService auth = new AuthService();
    var accessToken = await auth.getToken();
    if (accessToken == null) {
      log('trying to send request withour token exist');
      return super.onRequest(options, handler);
    }
    options.headers["Authorization"] = "Bearer " + accessToken.toString();
    return super.onRequest(options, handler);
  }

  @override
  onResponse(Response response, ResponseInterceptorHandler handler) {
    return super.onResponse(response, handler);
  }

  @override
  onError(DioError err, ErrorInterceptorHandler handler) async {
    // var url = err.request.uri;
    print("************************************************");
    print(err);

    super.onError(err, handler);
    if (err.response.statusCode == 403) {
      AuthService authservice = new AuthService();
      await authservice.initAction();
      locator<NavigationService>().navigateTo(Routes.root);
    } else if (err.response.statusCode == 401) {
      AuthService authservice = new AuthService();
      authservice.logout();
      locator<NavigationService>().navigateTo(Routes.root);
    }
  }
}
