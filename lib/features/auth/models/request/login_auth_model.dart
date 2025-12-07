class LoginAuthModel {
  final String? email;
  final String? password;

  LoginAuthModel({this.email, this.password});

  LoginAuthModel copyWith({String? email, String? password}) => LoginAuthModel(
    email: email ?? this.email,
    password: password ?? this.password,
  );

  factory LoginAuthModel.fromJson(Map<String, dynamic> json) =>
      LoginAuthModel(email: json['email'], password: json['password']);

  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}
