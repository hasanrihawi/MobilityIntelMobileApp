part of 'theme_bloc.dart';

abstract class ThemeState extends Equatable {
  final ThemeData themeData;
  final ThemeEnum themeEnum;
  const ThemeState(this.themeData, this.themeEnum);

  @override
  List<Object> get props => [];
}

class DarkThemeState extends ThemeState {
  DarkThemeState() : super(appThemeData[ThemeEnum.dark], ThemeEnum.dark);
}

class LightThemeState extends ThemeState {
  LightThemeState() : super(appThemeData[ThemeEnum.light], ThemeEnum.light);
}
