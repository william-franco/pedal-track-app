import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/features/bikes/bike_detail_view.dart';
import 'package:pedal_track_app/features/bikes/bike_view.dart';

class BikeRoutes {
  static String get bikes => '/bikes';
  static String get bikeDetail => '/bikes-detail';

  List<GoRoute> get routes => _routes;

  final List<GoRoute> _routes = [
    GoRoute(
      path: bikes,
      builder: (context, state) {
        return BikesView();
      },
    ),
    GoRoute(
      path: bikeDetail,
      builder: (context, state) {
        // final UserModel userModel = state.extra as UserModel;

        return BikeDetailsView();
      },
    ),
  ];
}
