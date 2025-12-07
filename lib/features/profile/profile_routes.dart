import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/features/profile/profile_view.dart';

class ProfileRoutes {
  static String get profile => '/profile';

  List<GoRoute> get routes => _routes;

  final List<GoRoute> _routes = [
    GoRoute(
      path: profile,
      builder: (context, state) {
        return ProfileView();
      },
    ),
  ];
}
