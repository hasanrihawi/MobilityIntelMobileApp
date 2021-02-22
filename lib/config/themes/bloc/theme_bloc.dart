import 'dart:async';

import 'package:MobilityIntelMobileApp/config/themes/theme_config.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeInitial> {
  ThemeBloc() : super(ThemeInitial(themeData: appThemeData[ThemeEnum.dark]));

  @override
  Stream<ThemeInitial> mapEventToState(
    ThemeEvent event,
  ) async* {
    if (event is ThemeChanged) {
      yield ThemeInitial(themeData: appThemeData[event.theme]);
    }
  }
}
