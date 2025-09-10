import 'package:flutter/material.dart';

const ColorList = <Color>[
  Colors.red,
  Colors.orange,
  Colors.yellow,
  Colors.green,
  Colors.blue,
  Colors.indigo,
  Colors.purple,
];

class AppTheme {
  final int selectedColor;
  final bool darkMode;

  AppTheme({this.selectedColor = 0, this.darkMode = false})
    : assert(
        selectedColor >= 0,
        'Color must be between 0 and ${ColorList.length - 1}',
      ),
      assert(
        selectedColor < ColorList.length,
        'Color must be between 0 and ${ColorList.length - 1}',
      );

  ThemeData theme() {
    return ThemeData(
      useMaterial3: true,
      brightness: darkMode ? Brightness.dark : Brightness.light,
      colorSchemeSeed: ColorList[selectedColor],
      appBarTheme: const AppBarTheme(centerTitle: true),
    );
  }

  AppTheme copyWith({int? selectedColor, bool? darkMode}) {
    return AppTheme(
      selectedColor: selectedColor ?? this.selectedColor,
      darkMode: darkMode ?? this.darkMode,
    );
  }

  List<Color> get colorList => ColorList;
}
