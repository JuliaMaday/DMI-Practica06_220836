import 'package:go_router/go_router.dart';
import 'package:cinemapedia_220836_/presentation/screens/screens.dart';

// Aquí se configura toda la parte de la navegación de la app.
// Básicamente le decimos a Flutter a qué pantallas se puede ir
// y cuál se muestra primero cuando abrimos la aplicación.

final appRouter = GoRouter(
  // Esta es la ruta inicial, o sea, la primera pantalla que aparece al abrir la app.
  initialLocation: '/',

  // Aquí se listan todas las rutas que va a tener la aplicación.
  routes: [
    // Esta es la ruta principal (la del inicio).
    // Muestra la pantalla donde aparecen las películas en cartelera.
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
    ),

    GoRoute(
      path: '/movie/:id',
      name: MovieScreen.name,
      builder: (context, state) {
        final movieID = state.pathParameters['id'] ?? 'no-id';
        return MovieScreen(movieID: movieID);
      }
    ),
  ],
);
