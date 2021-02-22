import 'dart:async';

import 'package:MobilityIntelMobileApp/config/themes/theme_config.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(DarkThemeState(themeData: appThemeData[ThemeEnum.dark]));

  @override
  Stream<ThemeState> mapEventToState(
    ThemeEvent event,
  ) async* {
    if (event is ThemeChanged) {
      if (event.theme == ThemeEnum.light)
        yield LightThemeState(themeData: appThemeData[event.theme]);
      else
        yield DarkThemeState(themeData: appThemeData[event.theme]);
    }
  }
}
