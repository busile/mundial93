import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'app_theme.dart';
import 'screens/day_screen.dart';
import 'screens/home_screen.dart';
import 'screens/itinerary_screen.dart';
import 'screens/logistics_screen.dart';

final _router = GoRouter(
  routes: [
    ShellRoute(
      builder: (ctx, state, child) => HomeScreen(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (ctx, state) => const ItineraryScreen(),
          routes: [
            GoRoute(
              path: 'day/:dayNumber',
              builder: (ctx, state) => DayScreen(
                  dayNumber: int.parse(state.pathParameters['dayNumber']!)),
            ),
          ],
        ),
        GoRoute(
          path: '/logistics',
          builder: (ctx, state) => const LogisticsScreen(),
        ),
      ],
    ),
  ],
);

void main() {
  runApp(const ProviderScope(child: MundialApp()));
}

class MundialApp extends StatelessWidget {
  const MundialApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        title: 'Mundial 2026',
        theme: appTheme,
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
      );
}
