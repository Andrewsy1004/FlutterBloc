part of 'theme_background_bloc.dart';

class ThemeBackgroundState extends Equatable {
  final AppTheme appTheme;

  const ThemeBackgroundState({required this.appTheme});

  ThemeBackgroundState copyWith({AppTheme? appTheme}) {
    return ThemeBackgroundState(appTheme: appTheme ?? this.appTheme);
  }

  @override
  List<Object> get props => [appTheme];
}
