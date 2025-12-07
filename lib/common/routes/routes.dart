import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/features/auth/routes/auth_routes.dart';
import 'package:pedal_track_app/features/bottom/bottom_routes.dart';

class Routes {
  static String get home => AuthRoutes.auth;

  final routes = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: home,
    routes: [...AuthRoutes().routes, ...BottomRoutes().routes],
  );
}
