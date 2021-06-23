import 'dart:async';

import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/authService.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc() : super(AuthenticationUninitialized());

  @override
  Stream<AuthenticationState> mapEventToState(
    AuthenticationEvent event,
  ) async* {
    AuthService authservice = new AuthService();

    if (event is AppStarted) {
      yield AuthenticationLoading();
      final bool hasToken = await authservice.isAuthenticated();
      print('Auth Bloc appStarted');

      if (hasToken) {
        print('Auth Bloc init token');
        await authservice.initAction();
        var isRegesterationCompleated = await authservice.getBusinessName();
        var userTopics = <UserTopics>[];
        userTopics = [];
        try {
          userTopics = await new RestApiService().getUserTopics();
        } catch (e) {
          yield AuthenticationUnauthenticated();
        }
        print('Business name is ' + isRegesterationCompleated.toString());
        if (isRegesterationCompleated == null) {
          await Future.delayed(const Duration(seconds: 5));
          await authservice.initAction();
          var isRegesterationCompleated = await authservice.getBusinessName();
          if (isRegesterationCompleated == null) {
            print('AuthenticationAuthenticatedNeedInformation');
            yield AuthenticationAuthenticatedNeedInformation();
          }
        }
        if (userTopics.length == 0) {
          yield AuthenticationAuthenticatedNeedTags();
        } else
          yield AuthenticationAuthenticated();
      } else {
        print('Auth Bloc AuthenticationUnauthenticated');
        yield AuthenticationUnauthenticated();
      }
    }

    if (event is NewTokenRequested) {
      print('Auth Bloc New TokenRequested');
      yield AuthenticationLoading();
      await authservice.loginAction();
      if (await authservice.isAuthenticated()) {
        print('Auth Bloc isAuthenticated');
        var isRegesterationCompleated = await authservice.getBusinessName();
        print('Business name is ' + isRegesterationCompleated.toString());
        var userTopics = <UserTopics>[];
        userTopics = [];
        try {
          userTopics = await new RestApiService().getUserTopics();
        } catch (e) {
          yield AuthenticationUnauthenticated();
        }

        if (isRegesterationCompleated == null) {
            await Future.delayed(const Duration(seconds: 5));
          await authservice.initAction();
          var isRegesterationCompleated = await authservice.getBusinessName();
          if (isRegesterationCompleated == null) {
            print('AuthenticationAuthenticatedNeedInformation');
            yield AuthenticationAuthenticatedNeedInformation();
          }
        } else if (userTopics.length == 0) {
          yield AuthenticationAuthenticatedNeedTags();
        } else
          yield AuthenticationAuthenticated();
      } else {
        print('Auth Bloc NOT isAuthenticated');
        yield AuthenticationUnauthenticated();
      }
    }

    if (event is LoggedIn) {
      print('Auth Bloc LoggedIn');
      yield AuthenticationLoading();
      await authservice.initAction();
      yield AuthenticationAuthenticated();
    }

    if (event is LoggedOut) {
      print('Auth Bloc LoggedOut');
      yield AuthenticationLoading();
      await authservice.logout();
      await UserService().deleteUser();
      yield AuthenticationUnauthenticated();
    }
  }
}
