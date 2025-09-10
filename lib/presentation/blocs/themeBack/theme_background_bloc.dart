import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../config/config.dart';

part 'theme_background_event.dart';
part 'theme_background_state.dart';

class ThemeBackgroundBloc
    extends Bloc<ThemeBackgroundEvent, ThemeBackgroundState> {
  ThemeBackgroundBloc() : super(ThemeBackgroundState(appTheme: AppTheme())) {
    on<ToggleThemeEvent>(_onToggleDarkMode);
    on<ChangeColorEvent>(_onChangeColor);
  }

  void _onToggleDarkMode(
    ThemeBackgroundEvent event,
    Emitter<ThemeBackgroundState> emit,
  ) {
    emit(
      state.copyWith(
        appTheme: state.appTheme.copyWith(darkMode: !state.appTheme.darkMode),
      ),
    );
  }

  void _onChangeColor(
    ChangeColorEvent event,
    Emitter<ThemeBackgroundState> emit,
  ) {
    if (event.colorIndex >= 0 && event.colorIndex < ColorList.length) {
      emit(
        state.copyWith(
          appTheme: state.appTheme.copyWith(selectedColor: event.colorIndex),
        ),
      );
    }
  }
}
