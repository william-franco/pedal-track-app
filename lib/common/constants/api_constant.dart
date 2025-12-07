class ApiConstant {
  // static const String _baseApi = 'http://localhost:5063/api';
  // static const String _baseApi = 'http://192.168.1.11:5063/api';
  static const String _baseApi = 'http://10.0.2.2:5063/api';
  // static const String _baseApi = 'http://10.219.90.31/api';

  static const String login = '$_baseApi/auth/login';
  static const String register = '$_baseApi/auth/register';
  static const String users = '$_baseApi/users';
}
