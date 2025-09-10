import 'package:go_router/go_router.dart';

import 'package:flutter_bloc_theme/presentation/presentation.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),

    GoRoute(
      path: '/Themechanger',
      builder: (context, state) => const Themechanger(),
    ),
  ],
);
