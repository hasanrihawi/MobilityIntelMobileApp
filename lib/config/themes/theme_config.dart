import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'dart:async';
import 'dark_theme.dart';

enum ThemeEnum { dark, light }

class ApplicationTheme {
  final ThemeEnum name;
  final ThemeData data;

  const ApplicationTheme(this.name, this.data);

  static ApplicationTheme getDarkTheme() {
    return ApplicationTheme(
        ThemeEnum.dark,
        ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: DarkThemeColors.background,
            backgroundColor: DarkThemeColors.blackBackground,
            dividerColor: DarkThemeColors.iconColorDark,
            accentColor: DarkThemeColors.primaryColor,
            primaryColor: DarkThemeColors.primaryColor,
            hintColor: DarkThemeColors.fontSecondaryColorDark,
            buttonColor: DarkThemeColors.primaryColor,
            canvasColor: DarkThemeColors.grayBackground,
            cardColor: DarkThemeColors.grayBackground,
            textSelectionColor: DarkThemeColors.fontColorDark,
            textSelectionHandleColor: DarkThemeColors.fontColorDarkTitle));
  }
}

class ThemeBloc {
  final Stream<ThemeData> themeDataStream;
  final Sink<ApplicationTheme> selectedTheme;

  factory ThemeBloc() {
    final selectedTheme = PublishSubject<ApplicationTheme>();
    final themeDataStream = selectedTheme.distinct().map((theme) => theme.data);
    return ThemeBloc._(themeDataStream, selectedTheme);
  }

  const ThemeBloc._(this.themeDataStream, this.selectedTheme);
}
