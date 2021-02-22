part of 'theme_bloc.dart';

abstract class ThemeState extends Equatable {
  final ThemeData themeData;
  const ThemeState(this.themeData);

  @override
  List<Object> get props => [];
}

class DarkThemeState extends ThemeState {
  final ThemeData themeData;

  DarkThemeState({
    @required this.themeData,
  }) : super(themeData);
}

class LightThemeState extends ThemeState {
  final ThemeData themeData;

  LightThemeState({
    @required this.themeData,
  }) : super(themeData);
}
