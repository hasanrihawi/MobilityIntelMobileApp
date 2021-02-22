part of 'theme_bloc.dart';

abstract class ThemeEvent extends Equatable {
  const ThemeEvent([List<ThemeEnum> list]);

  @override
  List<Object> get props => [];
}

class ThemeChanged extends ThemeEvent {
  final ThemeEnum theme;

  ThemeChanged({
    @required this.theme,
  }) : super([theme]);
}
