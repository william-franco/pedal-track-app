import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/features/maintenance/maintenance_view.dart';

class MaintenanceRoutes {
  static String get maintenance => '/maintenance';

  List<GoRoute> get routes => _routes;

  final List<GoRoute> _routes = [
    GoRoute(
      path: maintenance,
      builder: (context, state) {
        return MaintenanceView();
      },
    ),
  ];
}
