import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_theme/config/config.dart';
import 'package:flutter_bloc_theme/presentation/blocs/blocs.dart';

void main() {
  runApp(
    BlocProvider(create: (_) => ThemeBackgroundBloc(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeState = context.watch<ThemeBackgroundBloc>().state;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: themeState.appTheme.theme(),
      routerConfig: appRouter,
    );
  }
}
