import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/features/records/records_view.dart';

class RecordsRoutes {
  static String get records => '/records';

  List<GoRoute> get routes => _routes;

  final List<GoRoute> _routes = [
    GoRoute(
      path: records,
      builder: (context, state) {
        return RecordsView();
      },
    ),
  ];
}
