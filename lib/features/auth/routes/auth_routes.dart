import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/common/dependency_injectors/dependency_injector.dart';
import 'package:pedal_track_app/features/auth/views/auth_view.dart';
import 'package:pedal_track_app/features/auth/view_models/auth_view_model.dart';
import 'package:pedal_track_app/features/auth/views/login_auth_view.dart';
import 'package:pedal_track_app/features/auth/views/register_auth_view.dart';

class AuthRoutes {
  static String get auth => '/auth';
  static String get login => '/login';
  static String get register => '/register';

  List<GoRoute> get routes => _routes;

  final List<GoRoute> _routes = [
    GoRoute(
      path: auth,
      builder: (context, state) {
        return AuthView(authViewModel: locator<AuthViewModel>());
      },
    ),
    GoRoute(
      path: login,
      builder: (context, state) {
        return LoginAuthView(authViewModel: locator<AuthViewModel>());
      },
    ),
    GoRoute(
      path: register,
      builder: (context, state) {
        return RegisterAuthView(authViewModel: locator<AuthViewModel>());
      },
    ),
  ];
}
