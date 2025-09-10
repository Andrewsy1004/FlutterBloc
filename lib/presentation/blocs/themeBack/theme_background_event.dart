part of 'theme_background_bloc.dart';

abstract class ThemeBackgroundEvent {
  const ThemeBackgroundEvent();
}

class ToggleThemeEvent extends ThemeBackgroundEvent {}

class ChangeColorEvent extends ThemeBackgroundEvent {
  final int colorIndex;

  const ChangeColorEvent(this.colorIndex);
}
