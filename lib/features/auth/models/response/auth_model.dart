class AuthModel {
  final String? accessToken;
  final String? refreshToken;

  AuthModel({this.accessToken, this.refreshToken});

  AuthModel copyWith({String? accessToken, String? refreshToken}) => AuthModel(
    accessToken: accessToken ?? this.accessToken,
    refreshToken: refreshToken ?? this.refreshToken,
  );

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
    accessToken: json['accessToken'],
    refreshToken: json['refreshToken'],
  );

  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
  };
}
