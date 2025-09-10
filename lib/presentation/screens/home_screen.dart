import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_bloc_theme/presentation/blocs/blocs.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeState = context.watch<ThemeBackgroundBloc>().state;
    final colors = themeState.appTheme.colorList;
    final selectedColor = themeState.appTheme.selectedColor;

    return Scaffold(
      body: ListView(
        children: [
          ListTile(
            title: const Text('Theme Changer'),
            subtitle: const Text('Cambiar tema de la app'),
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              color: colors[selectedColor],
            ),
            onTap: () => context.push('/Themechanger'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Divider(color: colors[selectedColor]),
          ),
        ],
      ),
    );
  }
}
