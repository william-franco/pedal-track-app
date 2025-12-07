import 'package:flutter/material.dart';
import 'package:pedal_track_app/common/states/state.dart';
import 'package:pedal_track_app/features/auth/models/request/register_auth_model.dart';
import 'package:pedal_track_app/features/auth/models/response/user_registered_model.dart';
import 'package:pedal_track_app/features/auth/repositories/auth_repository.dart';
import 'package:pedal_track_app/features/auth/models/response/auth_model.dart';
import 'package:pedal_track_app/features/auth/models/request/login_auth_model.dart';

typedef _ViewModel = ChangeNotifier;
typedef LoginState = AppState<AuthModel>;
typedef RegisterState = AppState<UserRegisteredModel>;

abstract interface class AuthViewModel extends _ViewModel {
  bool get hasToken;
  LoginState get loginState;
  RegisterState get registerState;

  Future<void> login(LoginAuthModel login);
  Future<void> register(RegisterAuthModel register);
  Future<void> checkToken();
}

class AuthViewModelImpl extends _ViewModel implements AuthViewModel {
  final AuthRepository authRepository;

  AuthViewModelImpl({required this.authRepository});

  bool _hasToken = false;

  @override
  bool get hasToken => _hasToken;

  LoginState _loginState = InitialState();

  @override
  LoginState get loginState => _loginState;

  RegisterState _registerState = InitialState();

  @override
  RegisterState get registerState => _registerState;

  @override
  Future<void> login(LoginAuthModel login) async {
    _emitLogin(LoadingState());

    final result = await authRepository.login(login);

    final state = result.fold<LoginState>(
      onSuccess: (value) => SuccessState(data: value),
      onError: (error) => ErrorState(message: '$error'),
    );

    _emitLogin(state);
  }

  @override
  Future<void> register(RegisterAuthModel register) async {
    _emitRegister(LoadingState());

    final result = await authRepository.register(register);

    final state = result.fold<RegisterState>(
      onSuccess: (value) => SuccessState(data: value),
      onError: (error) => ErrorState(message: '$error'),
    );

    _emitRegister(state);
  }

  @override
  Future<void> checkToken() async {
    _hasToken = await authRepository.hasToken();
    notifyListeners();
  }

  void _emitLogin(LoginState newValue) {
    if (_loginState != newValue) {
      _loginState = newValue;
      notifyListeners();
      debugPrint('Login state: $_loginState');
    }
  }

  void _emitRegister(RegisterState newValue) {
    if (_registerState != newValue) {
      _registerState = newValue;
      notifyListeners();
      debugPrint('Register state: $_registerState');
    }
  }
}
