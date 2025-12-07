import 'package:get_it/get_it.dart';
import 'package:pedal_track_app/common/services/connection_service.dart';
import 'package:pedal_track_app/common/services/http_service.dart';
import 'package:pedal_track_app/common/services/storage_service.dart';
import 'package:pedal_track_app/features/auth/repositories/auth_repository.dart';
import 'package:pedal_track_app/features/auth/view_models/auth_view_model.dart';
import 'package:pedal_track_app/features/bottom/bottom_view_model.dart';

final locator = GetIt.instance;

void dependencyInjector() {
  _startConnectionService();
  _startHttpService();
  _startStorageService();
  _startFeatureAuth();
  _startFeatureBottom();
}

void _startConnectionService() {
  locator.registerLazySingleton<ConnectionService>(
    () => ConnectionServiceImpl(),
  );
}

void _startHttpService() {
  locator.registerLazySingleton<HttpService>(() => HttpServiceImpl());
}

void _startStorageService() {
  locator.registerLazySingleton<StorageService>(() => StorageServiceImpl());
}

void _startFeatureAuth() {
  locator.registerCachedFactory<AuthRepository>(
    () => AuthRepositoryImpl(
      connectionService: locator<ConnectionService>(),
      httpService: locator<HttpService>(),
      storageService: locator<StorageService>(),
    ),
  );
  locator.registerLazySingleton<AuthViewModel>(
    () => AuthViewModelImpl(authRepository: locator<AuthRepository>()),
  );
}

void _startFeatureBottom() {
  locator.registerLazySingleton<BottomViewModel>(() => BottomViewModelImpl());
}

Future<void> initDependencies() async {
  await locator<StorageService>().initStorage();
  // await Future.wait([
  //   locator<SettingViewModel>().getTheme(),
  //   locator<PermissionViewModel>().initMicrophonePermission(),
  // ]);
}

void resetDependencies() {
  locator.reset();
}

// void resetFeatureSetting() {
//   locator.unregister<SettingRepository>();
//   locator.unregister<SettingViewModel>();
//   _startFeatureSetting();
// }
