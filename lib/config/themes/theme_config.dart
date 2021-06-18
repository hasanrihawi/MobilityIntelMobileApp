import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

enum ThemeEnum { dark, light }

final appThemeData = {
  ThemeEnum.dark: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: DarkColors.background,
      backgroundColor: DarkColors.blackBackground,
      dividerColor: DarkColors.iconColor,
      accentColor: DarkColors.accentColor,
      primaryColor: DarkColors.primaryColor,
      hintColor: DarkColors.fontSecondaryColor,
      buttonColor: DarkColors.primaryColor,
      canvasColor: DarkColors.cardColor,
      cardColor: DarkColors.cardColor,
      // textSelectionColor: DarkColors.fontColor,
      // textSelectionHandleColor: DarkColors.fontColorTitle,
      textSelectionTheme: TextSelectionThemeData(
          selectionColor: DarkColors.fontColor,
          selectionHandleColor: DarkColors.fontColorTitle),
      bottomAppBarColor: DarkColors.bottomBar,
      highlightColor: DarkColors.highlightColor,
      iconTheme: new IconThemeData(
        color: DarkColors.iconColor,
      ),
      fontFamily: AppConstants.fontFamily),
  ThemeEnum.light: ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: LightColors.background,
      backgroundColor: LightColors.blackBackground,
      dividerColor: LightColors.iconColor,
      accentColor: LightColors.accentColor,
      primaryColor: LightColors.primaryColor,
      hintColor: LightColors.fontSecondaryColor,
      buttonColor: LightColors.primaryColor,
      canvasColor: LightColors.cardColor,
      cardColor: LightColors.cardColor,
      // textSelectionColor: LightColors.fontColor,
      // textSelectionHandleColor: LightColors.fontColorTitle,
      textSelectionTheme: TextSelectionThemeData(
          selectionColor: LightColors.fontColor,
          selectionHandleColor: LightColors.fontColorTitle),
      bottomAppBarColor: LightColors.bottomBar,
      highlightColor: LightColors.highlightColor,
      iconTheme: new IconThemeData(
        color: LightColors.iconColor,
      ),
      fontFamily: AppConstants.fontFamily),
};
