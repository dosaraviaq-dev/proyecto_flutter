import 'package:aplicacion_upea/presentation/screens/home_screen.dart';
import 'package:aplicacion_upea/presentation/screens/persona_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/persona',
      builder: (context, state) => const PersonaScreen(),
    ),
  ],
);
