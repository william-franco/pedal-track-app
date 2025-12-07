import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/features/home/home_view.dart';

class HomeRoutes {
  static String get home => '/home';

  List<GoRoute> get routes => _routes;

  final List<GoRoute> _routes = [
    GoRoute(
      path: home,
      builder: (context, state) {
        return HomeView();
      },
    ),
  ];
}
