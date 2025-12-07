import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/common/dependency_injectors/dependency_injector.dart';
import 'package:pedal_track_app/features/bikes/bike_routes.dart';
import 'package:pedal_track_app/features/bottom/bottom_view.dart';
import 'package:pedal_track_app/features/bottom/bottom_view_model.dart';
import 'package:pedal_track_app/features/home/home_routes.dart';
import 'package:pedal_track_app/features/maintenance/maintenance_routes.dart';
import 'package:pedal_track_app/features/profile/profile_routes.dart';
import 'package:pedal_track_app/features/records/records_routes.dart';

class BottomRoutes {
  static String get bottom => '/bottom';

  List<GoRoute> get routes => _routes;

  final List<GoRoute> _routes = [
    GoRoute(
      path: bottom,
      builder: (context, state) {
        return BottomView(
          bottomViewModel: locator<BottomViewModel>(),
          listOfViews:
              [
                HomeRoutes().routes.first,
                BikeRoutes().routes.first,
                MaintenanceRoutes().routes.first,
                RecordsRoutes().routes.first,
                ProfileRoutes().routes.first,
              ].map((route) {
                return route.builder!(context, state);
              }).toList(),
        );
      },
    ),
  ];
}
