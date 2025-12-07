import 'package:pedal_track_app/common/constants/api_constant.dart';
import 'package:pedal_track_app/common/results/result.dart';
import 'package:pedal_track_app/common/services/connection_service.dart';
import 'package:pedal_track_app/common/services/http_service.dart';
import 'package:pedal_track_app/common/services/storage_service.dart';
import 'package:pedal_track_app/features/auth/models/request/register_auth_model.dart';
import 'package:pedal_track_app/features/auth/models/response/auth_model.dart';
import 'package:pedal_track_app/features/auth/models/request/login_auth_model.dart';
import 'package:pedal_track_app/features/auth/models/response/user_registered_model.dart';

typedef LoginAuthResult = Result<AuthModel, Exception>;
typedef RegisterAuthResult = Result<UserRegisteredModel, Exception>;

abstract interface class AuthRepository {
  Future<LoginAuthResult> login(LoginAuthModel login);
  Future<RegisterAuthResult> register(RegisterAuthModel register);
  Future<bool> hasToken();
}

class AuthRepositoryImpl implements AuthRepository {
  final ConnectionService connectionService;
  final HttpService httpService;
  final StorageService storageService;

  AuthRepositoryImpl({
    required this.connectionService,
    required this.httpService,
    required this.storageService,
  });

  @override
  Future<LoginAuthResult> login(LoginAuthModel login) async {
    try {
      await connectionService.checkConnection();

      if (!connectionService.isConnected) {
        return ErrorResult(error: Exception('Device not connected.'));
      }

      final result = await httpService.postData(
        path: ApiConstant.login,
        data: login.toJson(),
        useAuth: false,
      );

      if (result.statusCode == 200 && result.data != null) {
        final auth = AuthModel.fromJson(result.data as Map<String, dynamic>);

        await storageService.setStringValue(
          key: 'TOKEN',
          value: auth.accessToken ?? '',
        );

        return SuccessResult(value: auth);
      }

      return ErrorResult(
        error: Exception('Failed login: ${result.statusCode}'),
      );
    } catch (error) {
      return ErrorResult(error: Exception('Unexpected error: $error'));
    }
  }

  @override
  Future<RegisterAuthResult> register(RegisterAuthModel register) async {
    try {
      await connectionService.checkConnection();

      if (!connectionService.isConnected) {
        return ErrorResult(error: Exception('Device not connected.'));
      }

      final result = await httpService.postData(
        path: ApiConstant.register,
        data: register.toJson(),
        useAuth: false,
      );

      if (result.statusCode == 200 && result.data != null) {
        final user = UserRegisteredModel.fromJson(
          result.data as Map<String, dynamic>,
        );

        // final auth = AuthModel.fromJson(result.data as Map<String, dynamic>);

        // await storageService.setStringValue(
        //   key: 'TOKEN',
        //   value: auth.accessToken ?? '',
        // );

        return SuccessResult(value: user);
      }

      return ErrorResult(
        error: Exception('Failed register user: ${result.statusCode}'),
      );
    } catch (error) {
      return ErrorResult(error: Exception('Unexpected error: $error'));
    }
  }

  @override
  Future<bool> hasToken() async {
    final token = await storageService.getStringValue(key: 'TOKEN');
    if (token != null && token != '') {
      return true;
    }
    return false;
  }
}
