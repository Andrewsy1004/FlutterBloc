import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_theme/presentation/blocs/blocs.dart';

class Themechanger extends StatelessWidget {
  static const String name = 'ThemeChanger';
  const Themechanger({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ThemeBackgroundBloc, ThemeBackgroundState>(
      listenWhen: (previous, current) =>
          previous.appTheme.darkMode != current.appTheme.darkMode,
      listener: (context, state) {
        final mode = state.appTheme.darkMode ? "Oscuro 🌙" : "Claro ☀️";

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text("Tema cambiado a $mode")));
      },
      builder: (context, themeState) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Theme Changer'),
            actions: [
              IconButton(
                onPressed: () {
                  context.read<ThemeBackgroundBloc>().add(ToggleThemeEvent());
                },
                icon: Icon(
                  themeState.appTheme.darkMode
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                ),
              ),
            ],
          ),
          body: const ThemeViewColors(),
        );
      },
    );
  }
}

class ThemeViewColors extends StatelessWidget {
  const ThemeViewColors({super.key});

  @override
  Widget build(BuildContext context) {
    final themeState = context.watch<ThemeBackgroundBloc>().state;
    final colors = themeState.appTheme.colorList;
    final selectedColor = themeState.appTheme.selectedColor;

    return ExpansionTile(
      title: const Text("Seleccione color de fondo"),
      subtitle: Text(
        "Color seleccionado radix: ${colors[selectedColor].toARGB32().toRadixString(16)}",
      ),
      children: [
        for (int index = 0; index < colors.length; index++)
          RadioListTile(
            title: Text("Color $index", style: TextStyle(color: colors[index])),
            subtitle: Text(colors[index].toARGB32().toRadixString(16)),
            activeColor: colors[index],
            value: index,
            groupValue: selectedColor,
            onChanged: (value) {
              context.read<ThemeBackgroundBloc>().add(ChangeColorEvent(index));
            },
          ),
      ],
    );
  }
}
