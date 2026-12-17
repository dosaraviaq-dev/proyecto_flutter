import 'package:aplicacion_upea/features/auth/presentation/screens/login_screen.dart';
import 'package:aplicacion_upea/features/products/presentation/screens/home_screen.dart';
import 'package:aplicacion_upea/features/products/presentation/screens/persona_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/persona',
      builder: (context, state) => const PersonaScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
  ],
);
