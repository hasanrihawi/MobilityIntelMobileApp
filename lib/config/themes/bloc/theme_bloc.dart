import 'dart:async';

import 'package:MobilityIntelMobileApp/config/themes/theme_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(DarkThemeState());

  @override
  Stream<ThemeState> mapEventToState(
    ThemeEvent event,
  ) async* {
    if (event is ThemeChanged) {
      Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
      final SharedPreferences prefs = await _prefs;
      await prefs.setString(
          AppConstants.appUserSelectedTheme, event.theme.toString());

      if (event.theme == ThemeEnum.light)
        yield LightThemeState();
      else
        yield DarkThemeState();
    }
  }

  static ThemeState getInitialState() {
    return DarkThemeState();
  }
}
