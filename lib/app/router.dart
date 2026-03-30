import 'package:go_router/go_router.dart';
import 'package:focusapp/screens/home_screen.dart';
import 'package:focusapp/screens/sounds_screen.dart';
import 'package:focusapp/screens/player_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, _) => const HomeScreen(),
    ),
    GoRoute(
      path: '/sounds/:id',
      builder: (context, state) =>
          SoundsScreen(categoryId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/player/:id',
      builder: (context, state) =>
          PlayerScreen(soundId: state.pathParameters['id']!),
    ),
  ],
);